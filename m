From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] Finer-grained firewall: allow specific hosts, in particular to SSH
Date: Sun, 26 Feb 2017 12:19:13 +0000
Message-ID: <22586.rc103103079@nixpkgs.nixlore.dev>
In-Reply-To: <22586.patch.db8d11e8cf60@nixpkgs.nixlore.dev>
References: <22586@nixpkgs.nixlore.dev> <22586.patch.db8d11e8cf60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22586#discussion_r103103079
X-GitHub-Login: Mic92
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

Can you remove these unrelated commits again? A different branch for this work would be ideal.
