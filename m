From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] Invidious: init
Date: Thu, 29 Aug 2019 00:44:22 +0000
Message-ID: <67664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67664
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Packages [invidious](https://github.com/omarroth/invidious), an alternative frontend for YouTube. With this module, running invidious is as simple as this!
```nix
{
  services.invidious.enable = true;
}
```

By default it runs on http://localhost:3000

- [x] Depends on https://github.com/NixOS/nixpkgs/pull/67510
- [x] Depends on https://github.com/NixOS/nixpkgs/pull/67805

There are still some things to do before this is ready (marked as TODO in the code), but it's very much usable in its current state.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67664
base-commit: b9a558aaa4e9a1101f68d76f1a2a79f1396b4d5b
