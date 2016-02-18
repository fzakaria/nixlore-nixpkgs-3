From: "anjefu" <anjefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: liferea hash error
Date: Thu, 18 Feb 2016 22:03:24 +0000
Message-ID: <13107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13107
X-GitHub-Login: anjefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Liferea 1.10.18 fails to install, possibly due to upstream changes to the binary (https://github.com/lwindolf/liferea/issues/310):

```
output path ‘/nix/store/2c8x8dkxsfisahy447mcggj335h6n6cg-liferea-1.10.18.tar.bz2’ has sha256 hash ‘0xyy0qm3h22b69if2hmg36jzvvljxb1w0zy2m2a28kdqfzpa6m8g’ when ‘0wpinar2cxyzq2j7ff7lznc08f0n6qjdm9aavsarbgdpaf2s1xvq’ was expected
```

My nixos-version is 16.03pre76756.885acea (Emu)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13107
