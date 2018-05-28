From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build of ghc-8.0.2 is broken
Date: Mon, 28 May 2018 10:12:19 +0000
Message-ID: <41166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41166
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ghc-8.0.2` does not compile in recent versions of `master`: https://hydra.nixos.org/build/75011641.

It looks to me like ad35019501e6b263e08ecb4c66f1ee6e3eee80f1 broke it (ping @oxij), but I haven't bisected things yet, so I might be wrong about this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41166
