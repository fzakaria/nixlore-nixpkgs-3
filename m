From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentracker: 2016-10-02 -> 2018-05-26
Date: Mon, 10 Sep 2018 15:34:03 +0000
Message-ID: <46437.rc216368835@nixpkgs.nixlore.dev>
In-Reply-To: <46437.patch.1cf44e6a07b5@nixpkgs.nixlore.dev>
References: <46437@nixpkgs.nixlore.dev> <46437.patch.1cf44e6a07b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46437#discussion_r216368835
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/opentracker/default.nix b/pkgs/applications/networking/p2p/opentracker/default.nix
> @@ -1,12 +1,12 @@
>  { stdenv, fetchgit, libowfat, zlib }:
>  
>  stdenv.mkDerivation {
> -  name = "opentracker-2016-10-02";
> +  name = "opentracker-2018-05-26";
>  
>    src = fetchgit {
>      url = "git://erdgeist.org/opentracker";

https seems appropriate: https://erdgeist.org/gitweb/opentracker
