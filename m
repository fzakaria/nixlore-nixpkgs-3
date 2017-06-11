From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb: 3.2.9 -> 3.4.4
Date: Sun, 11 Jun 2017 15:36:35 +0000
Message-ID: <26517.rc121284548@nixpkgs.nixlore.dev>
In-Reply-To: <26517.patch.a970598cb0ab@nixpkgs.nixlore.dev>
References: <26517@nixpkgs.nixlore.dev> <26517.patch.a970598cb0ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26517#discussion_r121284548
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/mongodb/default.nix b/pkgs/servers/nosql/mongodb/default.nix
> @@ -7,7 +7,7 @@
>  
>  with stdenv.lib;
>  
> -let version = "3.2.9";
> +let version = "3.4.4";

you didn't update the hash, this will still build `3.2.9`
