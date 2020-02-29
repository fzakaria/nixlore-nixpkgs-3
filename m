From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hookup: fix build
Date: Sat, 29 Feb 2020 00:14:04 +0000
Message-ID: <81322.r366753416@nixpkgs.nixlore.dev>
In-Reply-To: <81322@nixpkgs.nixlore.dev>
References: <81322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81322#pullrequestreview-366753416
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you also need to remove the `meta.broken = true` entries,  you only changed what gets fed into hackage2nix
