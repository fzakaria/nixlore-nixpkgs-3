From: "thall" <thall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pgadmin3 broken
Date: Sat, 23 Apr 2016 09:43:42 +0000
Message-ID: <14919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14919
X-GitHub-Login: thall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

cant build pgadmin3

```
...
checking for wx-config... /nix/store/m0lkjpahw5rcrc7bkjwy79f2y9zyk4g2-wxGTK-2.8.12.1/bin/wx-config
checking wxWidgets version... ok
checking wxWidgets in /nix/store/m0lkjpahw5rcrc7bkjwy79f2y9zyk4g2-wxGTK-2.8.12.1... ok
checking for xml2-config... /nix/store/qpkk6ad1ixrpkda0i7s6zamk9j4rxy91-libxml2-2.9.3-dev/bin/xml2-config
./configure: line 6723: /nix/store/4grjvirpkkf15frrgwpb423q2fda5jnj-libxml2-2.9.3/bin/xml2-config: No such file or directory
./configure: line 6724: /nix/store/4grjvirpkkf15frrgwpb423q2fda5jnj-libxml2-2.9.3/bin/xml2-config: No such file or directory
checking libxml2 in /nix/store/4grjvirpkkf15frrgwpb423q2fda5jnj-libxml2-2.9.3... failed
configure: error: Your libxml2 installation does not appear to be complete
builder for ‘/nix/store/fmkmgdfv7v9vj2994ilpgaq2pjs1jrjw-pgadmin3-1.22.1.drv’ failed with exit code 1
error: build of ‘/nix/store/fmkmgdfv7v9vj2994ilpgaq2pjs1jrjw-pgadmin3-1.22.1.drv’ failed 
```
### Steps to reproduce

nix-env -i pgadmin3
## Technical details
- System: 16.09pre81686.f1675d9 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre81686.f1675d9

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14919
