From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Nix minimal version: 1.10 -> 1.11
Date: Tue, 22 Aug 2017 06:40:47 +0000
Message-ID: <28458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28458
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ruby` attribute requires features from 1.11
```
$ nix-build -A ruby
error: cannot coerce a set to a string, at pkgs/development/interpreters/ruby/default.nix:57:17
```

Closes https://github.com/NixOS/nixpkgs/pull/28083
Also should be backported to 17.03.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28458
base-commit: 964799e556222b5115ca61823fd671488f8e718d
