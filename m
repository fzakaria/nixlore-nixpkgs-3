From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Finer-grained firewall: allow specific hosts, in particular to SSH
Date: Sun, 26 Feb 2017 13:04:08 +0000
Message-ID: <22586.rc103104171@nixpkgs.nixlore.dev>
In-Reply-To: <22586.rc103103079@nixpkgs.nixlore.dev>
References: <22586@nixpkgs.nixlore.dev> <22586.rc103103079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22586#discussion_r103104171
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/rust-packages.nix b/pkgs/top-level/rust-packages.nix
> @@ -7,9 +7,9 @@
> [...]
>  
>  let
> -  version = "2017-01-27";
> -  rev = "6a73a15e27364a0c191d61d52406bebb7639b657";
> -  sha256 = "1dklswbf3acfqid4vv7g2xpqc4gswjgh4ih9xjx3a0m3a69cw9lb";
> +  version = "2017-02-13";
> +  rev = "1e63b42f967d6bb3338526c3570bf81049153702";
> +  sha256 = "17w79fic6ndb724z7zywm1cisha362bjvs8sbvv740nrvsya41gy";

Thanks! After trying these hints out, they look like they would require me to dive into git command-line wizardry.
I'll definitely come back to this when I have more time, or start a new pull request altogether, now that I know what I wanted to do in the first place.
