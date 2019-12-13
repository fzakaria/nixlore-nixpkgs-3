From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rdbtools: init at 0.1.14
Date: Fri, 13 Dec 2019 10:18:09 +0000
Message-ID: <68631.rc357575049@nixpkgs.nixlore.dev>
In-Reply-To: <68631.rc357453898@nixpkgs.nixlore.dev>
References: <68631@nixpkgs.nixlore.dev> <68631.rc357453898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68631#discussion_r357575049
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5949,6 +5949,8 @@ in
>  
>    rc = callPackage ../shells/rc { };
>  
> +  rdbtools = callPackage ../development/tools/rdbtools { };

python2 is near EOL, use python3 please. I know im going to have to revisit this in a few weeks if i dont
