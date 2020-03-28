From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] linphone: 3.12.0 -> unstable-2020-03-06
Date: Sat, 28 Mar 2020 09:39:54 +0000
Message-ID: <82939.rc399642166@nixpkgs.nixlore.dev>
In-Reply-To: <82939.rc399133694@nixpkgs.nixlore.dev>
References: <82939@nixpkgs.nixlore.dev> <82939.rc399133694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82939#discussion_r399642166
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/belle-sip/default.nix b/pkgs/development/libraries/belle-sip/default.nix
> @@ -1,22 +1,25 @@
> [...]
> +  version = "unstable-2020-02-18";
>  
> -  src = fetchFromGitHub {
> -    owner = "BelledonneCommunications";
> -    repo = pname;
> -    rev = version;
> -    sha256 = "0q70db1klvhca1af29bm9paka3gyii5hfbzrj4178gclsg7cj8fk";
> +  src = fetchurl {

Done.
