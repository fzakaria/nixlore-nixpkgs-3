From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: staging: fetchurl failures
Date: Sat, 15 Jul 2017 16:17:40 +0000
Message-ID: <27406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27406
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know exact reason yet, but `fetchurl` derivations on staging now most often fail, even though everything looks like success.

My preliminary looking bounded the problem into 706f0c3849..1ebb059932; I suspect some return code on changes in stdenv's setup.sh, but it's partially just a hunch.  /cc @Ericson2314 in case of immediate idea what's wrong.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27406
