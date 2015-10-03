From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] davfs2: Fix broken build
Date: Sat, 03 Oct 2015 11:00:42 +0000
Message-ID: <10200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10200
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#10059 broke the build of davfs2, so I reverted the changes from #10059 and re-added the `neon` package in the old version and put it as build input of davfs2.

`davfs2` builds locally for me now.

@lethalman , @peti

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10200
base-commit: e0ebb928e1e27e1adefb893be9b4e31348539ae4
