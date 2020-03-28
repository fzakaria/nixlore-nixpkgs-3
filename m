From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] linphone: 3.12.0 -> unstable-2020-03-06
Date: Sat, 28 Mar 2020 09:40:32 +0000
Message-ID: <82939.rc399642212@nixpkgs.nixlore.dev>
In-Reply-To: <82939.rc399134051@nixpkgs.nixlore.dev>
References: <82939@nixpkgs.nixlore.dev> <82939.rc399134051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82939#discussion_r399642212
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mediastreamer/default.nix b/pkgs/development/libraries/mediastreamer/default.nix
> @@ -1,37 +1,31 @@
> [...]
> +  version = "unstable-2020-03-20";
>  
> -  src = fetchFromGitHub {
> -    owner = "BelledonneCommunications";
> -    repo = pname;
> -    rev = version;
> -    sha256 = "02745bzl2r1jqvdqzyv94fjd4w92zr976la4c4nfvsy52waqah7j";
> +  src = fetchurl {

Done.
