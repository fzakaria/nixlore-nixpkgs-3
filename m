From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ingen: unstable-2017-07-22 unstable-2019-12-09
Date: Mon, 20 Jan 2020 15:13:58 +0000
Message-ID: <78102.rc368598083@nixpkgs.nixlore.dev>
In-Reply-To: <78102.patch.ce6fdb27bad9@nixpkgs.nixlore.dev>
References: <78102@nixpkgs.nixlore.dev> <78102.patch.ce6fdb27bad9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78102#discussion_r368598083
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ingen/default.nix b/pkgs/applications/audio/ingen/default.nix
> @@ -1,23 +1,24 @@
> [...]
>  stdenv.mkDerivation  rec {
> -  name = "ingen-unstable-${rev}";
> -  rev = "2017-07-22";
> +  pname = "ingen";
> +  version = "unstable-2019-12-09";
> +  name = "${pname}-${version}";
>  
>    src = fetchgit {

you cant use fetchFromGitLab because of deepClone ?
