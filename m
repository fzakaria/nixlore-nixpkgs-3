From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: install desktop file and pixmaps
Date: Fri, 01 Nov 2019 16:45:22 +0000
Message-ID: <72418.rc341656356@nixpkgs.nixlore.dev>
In-Reply-To: <72418.rc341643738@nixpkgs.nixlore.dev>
References: <72418@nixpkgs.nixlore.dev> <72418.rc341643738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72418#discussion_r341656356
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bitcoin.nix b/pkgs/applications/blockchains/bitcoin.nix
> @@ -1,17 +1,27 @@
> [...]
> +  packaging = fetchFromGitHub {
> +    owner = "bitcoin-core";
> +    repo = "packaging";
> +    rev = "a48094dca1113fb6096768993d1b80d1a4ab5871";
> +    sha256 = "0kkbpw4kcxffdik35vvf35vdkcpjfacj1m6vxr73v4f1fzw1kx9m";
> +  };
> +
> +  src = fetchFromGitHub {

or fetch it directly from github ? https://github.com/bitcoin-core/packaging/pull/27/files#diff-5fde7a6d86053f0e1d88c0a2a238941f

oh I should read:
> I can also only copy pixmaps from GitHub and build from existing source

:+1:
