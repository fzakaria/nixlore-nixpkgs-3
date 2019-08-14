From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: System packages before per-user profiles?
Date: Wed, 14 Aug 2019 16:06:14 +0000
Message-ID: <66625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66625
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I show `PATH` on nixos, the system packages come before the per-user packages.

```
$ echo $PATH
/home/syd/bin:/run/wrappers/bin:/home/syd/.nix-profile/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/etc/profiles/per-user/syd/bin
```

Is this intended? Is there a way to switch those two around?

(Context: I'd like a system-wide vim without much config, and a per-user preconfigured vim, and I'd like the per-user package to take precedence.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66625
