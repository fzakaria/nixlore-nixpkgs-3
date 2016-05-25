From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_emscripten:_revision_bump_from_1.35.4_to_1.36.4,_wa?= =?utf-8?q?s_tested_with_comp=E2=80=A6?=
Date: Wed, 25 May 2016 02:07:20 +0000
Message-ID: <15684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15684
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

xml.js would not compile with an older version. the 1.36.4 was tested by compiling xml.js from https://github.com/kripken/xml.js/commit/95addcf845fa8393f3d3b1a0f747404a1a51ec2c 

see also:
https://github.com/NixOS/nixpkgs/issues/15636

requires:
`export EMCONFIGURE_JS=2` to make `tests` pass

@matthewbauer i know you are using it. maybe you want to say something about this before i hit merge.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15684
base-commit: 6140f167506fc872d58e20c26419fa058cdd7b68
