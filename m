From: "amurrayc" <amurrayc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpc: name clash causes mutual exclusion in nix-env
Date: Sat, 17 Jan 2015 01:27:20 +0000
Message-ID: <2367.c70348291@nixpkgs.nixlore.dev>
In-Reply-To: <2367@nixpkgs.nixlore.dev>
References: <2367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2367#issuecomment-70348291
X-GitHub-Login: amurrayc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is also a problem that, after installing mpc_cli correctly using the nixos.pkgs.mpc_cli attribute path,
nix-env -u "upgrades" it to nixos.pkgs.mpc (the other package).
