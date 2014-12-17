From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Update elm to 0.14.
Date: Wed, 17 Dec 2014 10:58:57 +0000
Message-ID: <5365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5365
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that elm now has a different package split: The existing
hackage Elm 0.13 script was split into elm-compiler, elm-make
and elm-package.

I kept the 0.13 version of elm around in case someone depends
on it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5365
base-commit: f5680cdd49ef437da3faf3f9e1c999b0fef29b00
