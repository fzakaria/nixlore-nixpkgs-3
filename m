From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmate: 2.2.0 -> 2.2.1
Date: Sun, 05 Mar 2017 11:16:53 +0000
Message-ID: <23326.rc104310151@nixpkgs.nixlore.dev>
In-Reply-To: <23326.patch.2ea14b1b83d6@nixpkgs.nixlore.dev>
References: <23326@nixpkgs.nixlore.dev> <23326.patch.2ea14b1b83d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23326#discussion_r104310151
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tmate/default.nix b/pkgs/tools/misc/tmate/default.nix
> @@ -2,13 +2,13 @@
> [...]
>  stdenv.mkDerivation rec {
>    name = "tmate-${version}";
> -  version = "2.2.0";
> +  version = "2.2.1";
>  
>    src = fetchFromGitHub {
> -    owner  = "nviennot";
> +    owner  = "tmate-io";

Can we have a comment on why the owner changed? 

Possibly in the commit itself?
