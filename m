From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add licenses
Date: Thu, 11 Oct 2018 14:42:11 +0000
Message-ID: <48209.rc224475707@nixpkgs.nixlore.dev>
In-Reply-To: <48209.rc224439768@nixpkgs.nixlore.dev>
References: <48209@nixpkgs.nixlore.dev> <48209.rc224439768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48209#discussion_r224475707
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libwacom/default.nix b/pkgs/development/libraries/libwacom/default.nix
> @@ -16,5 +16,6 @@ stdenv.mkDerivation rec {
>      platforms = platforms.linux;
>      homepage = https://sourceforge.net/projects/linuxwacom/;
>      description = "Libraries, configuration, and diagnostic tools for Wacom tablets running under Linux";
> +    license = licenses.gpl2Plus;

Yeah, I also looked at that site before claiming it looks like MIT. :smile:  I think that `licenses.mit` should be safe here. Thanks!

You can either update the library in this PR or open a new PR, doesn't matter IMHO. It should be a separate commit though. :+1:
