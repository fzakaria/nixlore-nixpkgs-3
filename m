From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Set allowUnfree to false by default
Date: Sat, 05 Apr 2014 20:08:57 +0000
Message-ID: <2134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2134
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `allowUnfree` configuration flag in Nixpkgs is currently set to `true`. It should be set to `false` (at least in NixOS) to prevent people from depending on unfree software by accident. This should make it less controversial to include Nix expressions and NixOS modules for unfree software, since they cannot cause users to end up with an unfree system unless they explicitly ask for it.

(Note that `allowUnfree` does permit redistributable firmware packages at the moment, which is probably unavoidable for the foreseeable future.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2134
