From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: add gnome3.gnome-builder
Date: Mon, 01 Jan 2018 16:24:32 +0000
Message-ID: <33270.rc159159004@nixpkgs.nixlore.dev>
In-Reply-To: <33270.r86063361@nixpkgs.nixlore.dev>
References: <33270@nixpkgs.nixlore.dev> <33270.r86063361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33270#discussion_r159159004
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/profiling/sysprof/default.nix b/pkgs/development/tools/profiling/sysprof/default.nix
> @@ -1,21 +1,35 @@
> [...]
> -stdenv.mkDerivation rec {
> -  name = "sysprof-1.2.0";
> -
> -  src = fetchurl {
> -    url = "http://www.sysprof.com/sysprof-1.2.0.tar.gz";
> -    sha256 = "1wb4d844rsy8qjg3z5m6rnfm72da4xwzrrkkb1q5r10sq1pkrw5s";
> +  src = fetchgit {
> +    url = "git://git.gnome.org/sysprof";

mirror://gnome/sources/sysprof…
