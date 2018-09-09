From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] watchexec: darwin support
Date: Sun, 09 Sep 2018 21:41:01 +0000
Message-ID: <46313.rc216170955@nixpkgs.nixlore.dev>
In-Reply-To: <46313.rc216166337@nixpkgs.nixlore.dev>
References: <46313@nixpkgs.nixlore.dev> <46313.rc216166337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46313#discussion_r216170955
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/watchexec/default.nix b/pkgs/tools/misc/watchexec/default.nix
> @@ -1,17 +1,24 @@
> [...]
> +  '';
>  
>    src = fetchFromGitHub {
>      owner = "watchexec";
>      repo = "watchexec";
>      rev = version;
> -    sha256 = "0zp5s2dy5zbar0virvy1izjpvvgwbz7rvjmcy6bph6rb5c4bhm70";
> +    sha256 = "1jib51dbr6s1iq21inm2xfsjnz1730nyd3af1x977iqivmwdisax";

Looks like. When I try this locally on x86_64-linux (starting with an all-zeroes hash), I get the original hash "0zp5s...". So @LnL7 what do we do about it?
