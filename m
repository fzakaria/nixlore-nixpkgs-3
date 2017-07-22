From: "KaiHa" <KaiHa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to represent license choice (disjunctively licensed software)
Date: Sat, 22 Jul 2017 15:41:10 +0000
Message-ID: <27566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27566
X-GitHub-Login: KaiHa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

There exists software (like _libgmp_ [1]) that gives you the choice between multiple licenses. According to the _SPDX_ specification [2] this is expressed through an _OR_ connection. I understand that an _AND_ connection of licenses is already available in _Nix_ through lists. But would it be possible to implement disjunction (choice)? 

If someone points me into the right direction I might give it a try.

[1] https://gmplib.org/
[2] https://spdx.org/spdx-specification-21-web-version#h.jxpfx0ykyb60

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27566
