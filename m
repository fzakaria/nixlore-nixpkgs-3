From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvorbis: document that patch for CVE-2017-14160 also fixes CVE-2018-10393.
Date: Wed, 18 Mar 2020 01:49:10 +0000
Message-ID: <82552.rc394063706@nixpkgs.nixlore.dev>
In-Reply-To: <82552.rc392637147@nixpkgs.nixlore.dev>
References: <82552@nixpkgs.nixlore.dev> <82552.rc392637147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82552#discussion_r394063706
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvorbis/default.nix b/pkgs/development/libraries/libvorbis/default.nix
> @@ -12,6 +12,7 @@ stdenv.mkDerivation rec {
>  
>    patches = [
>      (fetchpatch {
> +      # Also fixes CVE-2018-10393.

> After this we need to switch the PR to `staging` though because the name change is a mass rebuild.

I've done this now.
