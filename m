From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc-theme: 2017-05-12 -> 2018-07-13
Date: Tue, 25 Sep 2018 18:08:54 +0000
Message-ID: <43490.rc220298362@nixpkgs.nixlore.dev>
In-Reply-To: <43490.patch.380d404f65ad@nixpkgs.nixlore.dev>
References: <43490@nixpkgs.nixlore.dev> <43490.patch.380d404f65ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43490#discussion_r220298362
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/themes/arc/default.nix b/pkgs/misc/themes/arc/default.nix
> @@ -1,43 +1,55 @@
> [...]
> +  gnomeVersion = if gnome3.version == "3.24" || gnome3.version == "3.26" then "3.22" else gnome3.version;
>    pname = "arc-theme";
>  in
>  
>  stdenv.mkDerivation rec {
>    name = "${pname}-${version}";
> -  version = "2017-05-12";
> +  version = "2018-07-13";

It may be better to use a released version, instead of a simple revision. The latest released version is `20180715`, only two days after the revision used in the PR.
