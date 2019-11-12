From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] MinGW: Enable C++ threads with mcfgthreads
Date: Tue, 12 Nov 2019 06:51:37 +0000
Message-ID: <73195.rc345039575@nixpkgs.nixlore.dev>
In-Reply-To: <73195.patch.04cb05d20c78@nixpkgs.nixlore.dev>
References: <73195@nixpkgs.nixlore.dev> <73195.patch.04cb05d20c78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73195#discussion_r345039575
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/windows/mcfgthreads/default.nix b/pkgs/os-specific/windows/mcfgthreads/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchFromGitHub, autoreconfHook }:
> +
> +stdenv.mkDerivation {
> +  pname = "mcfgthreads";
> +  version = "git";

We usually use date of commit here instead of `git`.
