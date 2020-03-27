From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] linphone: 3.12.0 -> unstable-2020-03-06
Date: Fri, 27 Mar 2020 09:27:00 +0000
Message-ID: <82939.rc399133799@nixpkgs.nixlore.dev>
In-Reply-To: <82939.patch.7c5bff5428bc@nixpkgs.nixlore.dev>
References: <82939@nixpkgs.nixlore.dev> <82939.patch.7c5bff5428bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82939#discussion_r399133799
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/bzrtp/default.nix b/pkgs/development/libraries/bzrtp/default.nix
> @@ -1,26 +1,29 @@
> [...]
> +  version = "4.3.1";
>  
> -  src = fetchFromGitHub {
> -    owner = "BelledonneCommunications";
> -    repo = baseName;
> -    rev = version;
> -    sha256 = "0438zzxp82bj5fmvqnwlljkgrz9ab5qm5lgpwwgmg1cp78bp2l45";
> +  src = fetchurl {

use fetchFromGitLab
