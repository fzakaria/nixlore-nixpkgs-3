From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scribusUnstable: 2019-01-16 -> 1.5.5
Date: Sat, 10 Aug 2019 14:23:29 +0000
Message-ID: <66389.rc312704596@nixpkgs.nixlore.dev>
In-Reply-To: <66389.rc312701028@nixpkgs.nixlore.dev>
References: <66389@nixpkgs.nixlore.dev> <66389.rc312701028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66389#discussion_r312704596
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/scribus/unstable.nix b/pkgs/applications/office/scribus/unstable.nix
> @@ -1,26 +1,24 @@
> [...]
>  
>  let
>    pythonEnv = python2.withPackages(ps: [ps.tkinter ps.pillow]);
> -  revision = "22806";
>  in
>  stdenv.mkDerivation rec {
> -  name = "scribus-unstable-${version}";
> -  version = "2019-01-16";

That's weird. I got the link to the change log from this recent [release announcement on their mailing list](http://lists.scribus.net/pipermail/scribus/2019-August/055703.html). I guess the date 2018-04-28 means, that the changelog was released on the last release 1.5.4 and got appended until recently.
I also checked the checksum in the announcement mail and they match with the tar ball introduced by this PR.
