From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixpkgs manual: Fix license strings docs
Date: Wed, 24 Feb 2016 00:51:21 +0000
Message-ID: <13409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13409
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrong usage of unfree-redistributable fixed in ea242619fb0028f830238a0fa1b19277d14508ff can be explaind by unclear documentation, specifically the section in the nixpkgs manual describing generic licenses it is written to use attributes from `stdenv.lib.licenses` but in the list the strings form was documented without quotation marks.

This confuses people because the package builds fine locally but fails the tests on travis-ci.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13409
base-commit: 45ea4956d8144ce3dc46617b6c982ead57fe4f96
