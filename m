From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: weechat no longer includes guile plugin on master
Date: Thu, 27 Apr 2017 16:41:44 +0000
Message-ID: <25270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25270
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`lib/weechat/plugins/guile.so`, present on 17.03, is missing from master since guile was upgraded to 2.2 (5498dd6364f102e1d5a15433f49c97447da45e65).

At least for now we have this issue to document it; nobody seems to be missing it (yet!).

### Steps to reproduce
(on master) `nix-build '<nixpkgs>' -A weechat`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25270
