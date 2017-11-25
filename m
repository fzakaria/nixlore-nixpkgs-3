From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: parallels-guest.nix is broken
Date: Sat, 25 Nov 2017 01:13:14 +0000
Message-ID: <31882.c346910876@nixpkgs.nixlore.dev>
In-Reply-To: <31882@nixpkgs.nixlore.dev>
References: <31882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31882#issuecomment-346910876
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Take a look at https://nixos.org/nixpkgs/manual/#chap-quick-start and https://nixos.org/nixpkgs/manual/#idm140737318579552 on how to make changes to Nixpkgs. Basically for a one time fix, you obtain a copy of nixpkgs, edit the file in question, and do a `nix-env -i` or `nix-build` or `nixos-rebuild switch -I nixpkgs=path/to/nixpkgs`. I can't fix this issue without your help because I don't have access to `prl-tools-lin.iso`.
