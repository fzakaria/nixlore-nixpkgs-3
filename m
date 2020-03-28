From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] linphone: 3.12.0 -> unstable-2020-03-06
Date: Sat, 28 Mar 2020 09:40:09 +0000
Message-ID: <82939.rc399642184@nixpkgs.nixlore.dev>
In-Reply-To: <82939.rc399133799@nixpkgs.nixlore.dev>
References: <82939@nixpkgs.nixlore.dev> <82939.rc399133799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82939#discussion_r399642184
X-GitHub-Login: jluttine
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

Done.
