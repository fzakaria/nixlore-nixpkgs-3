From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hookup: fix build
Date: Sat, 29 Feb 2020 10:27:10 +0000
Message-ID: <81322.c592930204@nixpkgs.nixlore.dev>
In-Reply-To: <81322@nixpkgs.nixlore.dev>
References: <81322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81322#issuecomment-592930204
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you also need to remove the `meta.broken = true` entries, you only changed what gets fed into hackage2nix

That's fine; 'hackage-packges.nix` will be re-generated automatically based on those changed configuration files. See https://www.youtube.com/watch?v=KLhkAEk8I20 for further details.
