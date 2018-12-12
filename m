From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vscode-extensions: init vim, github, theme-onelight
Date: Wed, 12 Dec 2018 21:39:45 +0000
Message-ID: <51921.rc241194969@nixpkgs.nixlore.dev>
In-Reply-To: <51921.patch.e557e17be99a@nixpkgs.nixlore.dev>
References: <51921@nixpkgs.nixlore.dev> <51921.patch.e557e17be99a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51921#discussion_r241194969
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/nix/default.nix b/pkgs/misc/vscode-extensions/nix/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +        name = "Nix";
> +        publisher = "bbenoist";
> +        version = "1.0.1";
> +        sha256 = "0zd0n9f5z1f0ckzfjr38xw2zzmcxg1gjrava7yahg5cvdcw6l35b";
> +    };
> +    meta = with stdenv.lib; {
> +      description = ''
> +        Pull Request Provider for GitHub

Correct description?
