From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mplayer: 1.3.0 -> 1.4
Date: Sat, 31 Aug 2019 04:13:23 +0000
Message-ID: <67733.rc319710618@nixpkgs.nixlore.dev>
In-Reply-To: <67733.patch.37ca624faabc@nixpkgs.nixlore.dev>
References: <67733@nixpkgs.nixlore.dev> <67733.patch.37ca624faabc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67733#discussion_r319710618
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mplayer/default.nix b/pkgs/applications/video/mplayer/default.nix
> @@ -89,11 +89,11 @@ let
>  in
>  
>  stdenv.mkDerivation rec {
> -  name = "mplayer-1.3.0";
> +  name = "mplayer-1.4";

can you switch this to use pname and version?
