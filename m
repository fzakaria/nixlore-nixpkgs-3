From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] linphone: 3.12.0 -> unstable-2020-03-06
Date: Sat, 28 Mar 2020 09:39:37 +0000
Message-ID: <82939.rc399642133@nixpkgs.nixlore.dev>
In-Reply-To: <82939.rc399133387@nixpkgs.nixlore.dev>
References: <82939@nixpkgs.nixlore.dev> <82939.rc399133387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82939#discussion_r399642133
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/belcard/default.nix b/pkgs/development/libraries/belcard/default.nix
> @@ -1,24 +1,25 @@
> [...]
>  
> -  src = fetchFromGitHub {
> -    owner = "BelledonneCommunications";
> -    repo = baseName;
> -    rev = version;
> -    sha256 = "1pwji83vpsdrfma24rnj3rz1x0a0g6zk3v4xjnip7zf2ys3zcnlk";
> +  src = fetchurl {
> +    url = "https://gitlab.linphone.org/BC/public/${pname}/-/archive/${version}/${pname}-${version}.tar.gz";

Thanks, done.
