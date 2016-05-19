From: "olejorgenb" <olejorgenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Current version of dropbox in 16.03 is soon outdated
Date: Thu, 19 May 2016 21:37:15 +0000
Message-ID: <15564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15564
X-GitHub-Login: olejorgenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps to reproduce

```
$ dropbox status
You're using an old version of Dropbox. Please update within the next 5 days to continue using Dropbox.
```

https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/dropbox/default.nix#L22
https://github.com/NixOS/nixpkgs/blob/release-16.03/pkgs/applications/networking/dropbox/default.nix#L22
## Technical details
- System: NixOS: 16.03.802.01f5711 (Emu)
- Nix version: 1.11.2
- Nixpkgs version: 16.03.802.01f5711

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15564
