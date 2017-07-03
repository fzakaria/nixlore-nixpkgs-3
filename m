From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Incomplete TAP support in ruby-modules
Date: Mon, 03 Jul 2017 00:18:08 +0000
Message-ID: <27071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27071
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

There's a testing framework in pkgs/development/ruby-modules/testing which implements the required parts of [TAP](http://testanything.org/tap-specification.html). Notably, output for a the test directive and test YAML are currently omitted. At @0xABAB's urging [here](https://github.com/NixOS/nixpkgs/pull/25980#pullrequestreview-46989380) I've created this issue to track expanding TAP support to include those outputs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27071
