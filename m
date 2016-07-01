From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Upgrading to nixos-16.03-small shows these errors at stage 1 booting
Date: Fri, 01 Jul 2016 13:22:39 +0000
Message-ID: <16644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16644
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```
killall: cryptsetup: no process killed
```

It's shown 7 times.
### Steps to reproduce

I'm using LUKS of course.
## Technical details
- System: 16.03.git.72a31bd (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: Custom git repo tracking nixos-16.03-small.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16644
