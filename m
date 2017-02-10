From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: infinite recursion with lib.mapAttrsToList
Date: Fri, 10 Feb 2017 12:01:07 +0000
Message-ID: <22625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22625
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for more details see:
  https://stackoverflow.com/questions/42150082/lib-mapattrstolist-and-infinite-recursion

the problem is that i've attempted to use `cfg.networks` with multiple algorithms but using `lib.mapAttrsToList` leads to infinite recursion:

```
error: infinite recursion encountered, at /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/lib/modules.nix:59:71
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22625
