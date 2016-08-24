From: "gkleen" <gkleen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: googleearth missing fontconfig
Date: Wed, 24 Aug 2016 10:38:17 +0000
Message-ID: <17956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17956
X-GitHub-Login: gkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Google Earth fails to start saying:
`./googleearth-bin: error while loading shared libraries: libfontconfig.so.1: cannot open shared object file: No such file or directory`
### Steps to reproduce

```
$ nix-shell -p googleearth --run googleearth
```
## Technical details
- System: `16.09pre88945.5120af0 (Flounder)`
- Nix version: `nix-env (Nix) 1.11.2`
- Nixpkgs version: `16.09pre88945.5120af0`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17956
