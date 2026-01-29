# Coturn TURN Server for Screen Mirror

This is a TURN (Traversal Using Relays around NAT) server deployment for the Screen Mirror application. It enables peer-to-peer connections between devices on different networks by relaying media through this server.

## What is TURN?

TURN (Traversal Using Relays around NAT) is a protocol that allows WebRTC peers to communicate through a relay server when direct peer-to-peer connection is not possible due to NAT/firewall restrictions.

## Server Details

- **Server Type**: Coturn (open-source TURN server)
- **Ports**:
  - 3478 (TCP/UDP) - Standard TURN port
  - 5349 (TCP/UDP) - TURN over TLS port
- **Credentials**:
  - Username: `screenmirror`
  - Password: `screenmirror123`
- **Realm**: `screenmirror.onrender.com`

## Deployment on Render

### Prerequisites
- GitHub account
- Render account (free tier available)
- This repository pushed to GitHub

### Steps to Deploy

1. **Push to GitHub**
   ```bash
   cd coturn-server
   git add .
   git commit -m "Add coturn TURN server deployment"
   git push origin main
   ```

2. **Deploy on Render**
   - Go to https://dashboard.render.com
   - Click "New +" → "Web Service"
   - Connect your GitHub repository
   - Select the `coturn-server` directory as the root directory
   - Set the following:
     - **Name**: `screenmirror-turn-server`
     - **Runtime**: Docker
     - **Region**: Oregon (or closest to you)
     - **Plan**: Free
   - Click "Create Web Service"

3. **Get the Server URL**
   - Once deployed, Render will assign a URL like: `screenmirror-turn-server.onrender.com`
   - This is your TURN server address

4. **Update Android and Browser Code**
   - Replace the TURN server addresses in your code with the new Render URL
   - See the update instructions below

## Configuration

The server is configured with:
- **Listening on all interfaces** (0.0.0.0)
- **User authentication** enabled
- **Fingerprint** enabled for security
- **Message integrity check** enabled
- **Relay enabled** (not STUN-only mode)

## Updating Your Application

### Android (WebRTCManager.kt)

Replace the TURN server configuration with:

```kotlin
// TURN server - Coturn on Render
PeerConnection.IceServer.builder("turn:screenmirror-turn-server.onrender.com:3478")
    .setUsername("screenmirror")
    .setPassword("screenmirror123")
    .createIceServer(),
PeerConnection.IceServer.builder("turn:screenmirror-turn-server.onrender.com:3478?transport=tcp")
    .setUsername("screenmirror")
    .setPassword("screenmirror123")
    .createIceServer(),
PeerConnection.IceServer.builder("turn:screenmirror-turn-server.onrender.com:5349")
    .setUsername("screenmirror")
    .setPassword("screenmirror123")
    .createIceServer(),
PeerConnection.IceServer.builder("turn:screenmirror-turn-server.onrender.com:5349?transport=tcp")
    .setUsername("screenmirror")
    .setPassword("screenmirror123")
    .createIceServer(),
```

### Browser (index.html)

Replace the TURN server configuration with:

```javascript
const iceServers = {
    iceServers: [
        // STUN servers
        { urls: 'stun:stun.l.google.com:19302' },
        { urls: 'stun:stun1.l.google.com:19302' },

        // TURN server - Coturn on Render
        {
            urls: [
                'turn:screenmirror-turn-server.onrender.com:3478',
                'turn:screenmirror-turn-server.onrender.com:3478?transport=tcp',
                'turn:screenmirror-turn-server.onrender.com:5349',
                'turn:screenmirror-turn-server.onrender.com:5349?transport=tcp'
            ],
            username: 'screenmirror',
            credential: 'screenmirror123'
        }
    ]
};
```

## Monitoring

To view server logs on Render:
1. Go to your service dashboard
2. Click "Logs" tab
3. View real-time logs

## Troubleshooting

### No relay candidates generated
- Check that the TURN server is running (check Render logs)
- Verify credentials are correct
- Ensure firewall allows ports 3478 and 5349

### Connection still fails
- Check browser console for errors
- Check Android logcat for errors
- Verify TURN server URL is correct
- Test with `getConnectionDiagnostics()` in browser console

## Performance

The free tier on Render should handle:
- Multiple concurrent connections
- Bandwidth up to the Render free tier limits
- Suitable for personal/small team use

For production use, consider upgrading to a paid plan or self-hosting.

## Security Notes

- Change the default credentials in production
- Use TLS (TURNS) for encrypted connections
- Restrict allowed peer IPs if needed
- Monitor bandwidth usage

## References

- [Coturn Documentation](https://github.com/coturn/coturn)
- [TURN Protocol (RFC 5766)](https://tools.ietf.org/html/rfc5766)
- [WebRTC TURN Configuration](https://developer.mozilla.org/en-US/docs/Web/API/RTCIceServer)
