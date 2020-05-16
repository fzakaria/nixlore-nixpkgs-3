From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago: 1.3.5 -> 1.4.2
Date: Sat, 16 May 2020 17:42:40 +0000
Message-ID: <87676.rc426174318@nixpkgs.nixlore.dev>
In-Reply-To: <87676.rc426083642@nixpkgs.nixlore.dev>
References: <87676@nixpkgs.nixlore.dev> <87676.rc426083642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87676#discussion_r426174318
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/katago/default.nix b/pkgs/games/katago/default.nix
> @@ -34,15 +35,24 @@ let
> [...]
>      owner = "lightvector";
>      repo = "katago";
>      rev = "v${version}";
> -    sha256 = "1625s3fh0xc2ldgyl6sjdjmpliyys7rzzkcys6h9x6k828g8n0lq";
> +    sha256 = "0qdc9hgbzd175b2xkjs62dy6gyybcn9lf1mifiyhjbzjpgv192h4";
>    };
>  
> +  # To workaround CMake 3.17.0's new buggy behavior wrt CUDA Compiler testing

That's fair, I'll edit the PR to include the two issues.
