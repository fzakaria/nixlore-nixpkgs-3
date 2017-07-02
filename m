From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] stdenv: Refactor meta checks
Date: Sun, 02 Jul 2017 12:46:31 +0000
Message-ID: <27045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27045
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a first stage of #22277 ATM, doing almost nothing but separating the meta-checking code.

I think I now understand why the previous PR and this one have a slight performance regression, and I'll look into fixing it, hopefully before we merge this.

@Ericson2314: I assume you don't want to change the meta-checking code significantly for now and just want it out of the way.  Still, the performance fixes will need some small changes to stdenv's `default.nix`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27045
base-commit: e08e354e0405ffec2159331282cff68be30dd515
