From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Remove stdenv.isCross
Date: Mon, 06 Aug 2018 21:50:40 +0000
Message-ID: <44367.c410864148@nixpkgs.nixlore.dev>
In-Reply-To: <44367@nixpkgs.nixlore.dev>
References: <44367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44367#issuecomment-410864148
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like stage-1.nix has reference to `isCross` that needs fixing?

nixos/modules/system/boot/stage-1.nix
