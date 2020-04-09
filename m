From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "iso-image: normalize volumeID"
Date: Thu, 09 Apr 2020 23:47:04 +0000
Message-ID: <84864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84864
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#83551

I was soo close, it broke aarch64-linux minimal image
```
error: 
Failed assertions:
- isoImage.volumeID nixos-minimal-20.03-aarch64-linux is 33 characters. That is 1 characters longer than the limit of 32.
(use '--show-trace' to show detailed location information)
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84864
base-commit: 8583d99e429a99ded8c7e9433afc00cd37c27672
