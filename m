From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlint: init at 0.1.7
Date: Wed, 13 Jun 2018 07:44:02 +0000
Message-ID: <41901.rc194983321@nixpkgs.nixlore.dev>
In-Reply-To: <41901.rc194949644@nixpkgs.nixlore.dev>
References: <41901@nixpkgs.nixlore.dev> <41901.rc194949644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41901#discussion_r194983321
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1489,6 +1489,8 @@ with pkgs;
>      utillinux = utillinuxMinimal;
>    };
>  
> +  sqlint = callPackage ../development/tools/sqlint { };

Sometimes packages of similar category are kept together. Sometimes they get out of order due merges being delayed.
We still try to keep them alphabetical since this avoids merge conflicts.
