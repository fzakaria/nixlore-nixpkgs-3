From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dwarf-fortress: add dfhack
Date: Sat, 26 Sep 2015 23:17:56 +0000
Message-ID: <10082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10082
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added [dfhack](https://github.com/DFHack/dfhack) as an option to dwarf-fortress via the enableDFHack option.

At the same I did do some refactoring in order to keep the code clean, adding template files, etc. Otherwise I feel the addition of dfhack would have made things quite ugly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10082
base-commit: 5a162cd06891c23a05a4b3070d89d8e78821e4e8
