From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] make wget build on darwin
Date: Wed, 04 Feb 2015 08:13:52 +0000
Message-ID: <6138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6138
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one is a bit weird, perl is required for a regular build on darwin in order to build the manpage, but presumably not on linux?

Also, some of the tests that deal with accented characters in URIs currently fail on darwin.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6138
base-commit: ad60eaedf1d761f1a83b773f0bc2dd985f5f404d
