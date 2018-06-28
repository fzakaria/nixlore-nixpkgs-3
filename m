From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: macOS 10.14 Mojave
Date: Thu, 28 Jun 2018 08:35:32 +0000
Message-ID: <42719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42719
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, here comes:

```
› nix
dyld: Library not loaded: /usr/lib/system/libsystem_network.dylib
  Referenced from: /nix/store/12yshvbpz9hjn7khzzf0ar67kaw6g7f7-Libsystem-osx-10.11.6/lib/libSystem.B.dylib
  Reason: image not found
zsh: abort      nix
```

As far as I can tell, this happens to any nix-built binary.

I’ll try to look into it later today and will keep you updated.

@LnL7 @copumpkin @matthewbauer @dhess

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42719
