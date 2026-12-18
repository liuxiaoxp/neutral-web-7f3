#!/bin/sh
printf '%s' "{\"inbounds\":[{\"port\":10000,\"listen\":\"0.0.0.0\",\"protocol\":\"vless\",\"settings\":{\"clients\":[{\"id\":\"$UUID\"}],\"decryption\":\"none\"},\"streamSettings\":{\"network\":\"ws\",\"wsSettings\":{\"path\":\"$WS_PATH\"}}}],\"outbounds\":[{\"protocol\":\"freedom\"}]}" > /tmp/c.json
exec /usr/local/bin/xray run -c /tmp/c.json
