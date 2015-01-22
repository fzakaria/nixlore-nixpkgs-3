From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Nixui
Date: Thu, 22 Jan 2015 04:46:34 +0000
Message-ID: <5896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5896
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Add newer version of nodewebkit as separate derivation.. with 0.9.2 version Zed is working well, but animations in NixUI are not smooth, as for the 0.11.2 .. NixUI animations are smooth, but Zed does not work at all.
2. At last the NixUI is here, still missing some features.. like.. updating the channel and editing the configuration file.
   aaaand... you know.. for the bugs and suggestions: https://github.com/matejc/nixui/issues

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5896
base-commit: 23ffd6ad225e12a5135eb46d8af6e367c15fa38e
