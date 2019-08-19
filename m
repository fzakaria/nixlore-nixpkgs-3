From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gofumpt: Init at 2019-07-29
Date: Mon, 19 Aug 2019 11:07:23 +0000
Message-ID: <66892.rc315155072@nixpkgs.nixlore.dev>
In-Reply-To: <66892.patch.4d30eb6e7e97@nixpkgs.nixlore.dev>
References: <66892@nixpkgs.nixlore.dev> <66892.patch.4d30eb6e7e97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66892#discussion_r315155072
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gofumpt/default.nix b/pkgs/development/tools/gofumpt/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    repo = "gofumpt";
> +    rev = "96300e3d49fbb3b7bc9c6dc74f8a5cc0ef46f84b";
> +    sha256 = "169hwggbhlr6ga045d6sa7xsan3mnj19qbh63i3h4rynqlppzvpf";
> +  };
> +
> +  modSha256 = "1g7dkl60zwlk4q2gwx2780xys8rf2c4kqyy8gr99s5y342wsbx2g";
> +
> +  meta = with lib; {

can you add a description ?
