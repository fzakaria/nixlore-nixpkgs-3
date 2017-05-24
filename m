From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Put docstrings for types in types.nix
Date: Wed, 24 May 2017 10:50:23 +0000
Message-ID: <26055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26055
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/21875 intoduced `coercedTo`, but didn’t bother to document the type in any way.

Introducing a new (non-trivial) type means including
1) A docstring with a short explanation
2) An entry [in the manual](https://nixos.org/nixos/manual/index.html#sec-option-types) with extensive description and a usage example.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26055
