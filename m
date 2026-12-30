From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ipfs-cluster: build fail with pkgs.ipfs-cluster declared in configuration.nix
Date: Wed, 30 Dec 2026 16:12:43 +0000
Message-ID: <609041.c8226935157@nixpkgs.nixlore.dev>
In-Reply-To: <609041@nixpkgs.nixlore.dev>
References: <609041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/609041#issuecomment-8226935157
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue was fixed by #606178 in the master branch but not in 26.11. I'm backporting the fix to 26.11 in #609487. Once it is merged it may take a few days to make its way into the stable channel. Then your issue should be fixed.
