From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmate: 2.2.0 -> 2.2.1
Date: Sun, 05 Mar 2017 14:32:04 +0000
Message-ID: <23326.rc104314049@nixpkgs.nixlore.dev>
In-Reply-To: <23326.rc104310151@nixpkgs.nixlore.dev>
References: <23326@nixpkgs.nixlore.dev> <23326.rc104310151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23326#discussion_r104314049
X-GitHub-Login: manveru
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

Well, if you go to https://github.com/nviennot/tmate you'll be redirected to https://github.com/tmate-io/tmate so I'd say the author created an org and moved the repo there. I'm simply reflecting that change.
