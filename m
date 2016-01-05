From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] linux: translate kernel config to structured config
Date: Tue, 05 Jan 2016 14:25:23 +0000
Message-ID: <12158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12158
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this isn't used yet; I'm just seeing what people think. If feedback is positive I'll actually plug it into the real config machinery. I considered doing something fancier by modeling options with the module system but it seemed like a lot of effort for not much gain when in practice most people don't tweak most options, and there's only a handful that people often turn on and off.

This is one approach to #11994.

cc @aszlig whose merging code I borrowed

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12158
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
