# AGENTS.md — twinerd/pay-twinerd-com

Follow `/home/tom/github/AGENTS.md` and `.governance/manifest.json`.
- Authentication via PersonAuth (`pay-twinerd-com`) is mandatory (`HTTP 401` when unauthenticated).
- Keep channel HMAC secrets strictly outside Git in `/var/www/vhosts/twinerd.com/pay-twinerd-com-private/channel.config.php`.
- Run `make test` and `wellman check` before claiming done.
