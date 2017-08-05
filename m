From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghcWithHoogle broken in master
Date: Sat, 05 Aug 2017 09:31:06 +0000
Message-ID: <27953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27953
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ghcWithHoogle` is broken in current versions of `master`, i.e. the generated documentation no longer contains any library except the normal ghc base libraries.

I'm pretty sure this function was broken by 8d76eff, since the symptoms look exactly like those from https://github.com/NixOS/nixpkgs/issues/27873.

Ping: @Ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27953
