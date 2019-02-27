From: "hhm0" <hhm0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cuetools: symlink cuetag to cuetag.sh
Date: Wed, 27 Feb 2019 01:20:43 +0000
Message-ID: <56397.rc260559206@nixpkgs.nixlore.dev>
In-Reply-To: <56397.rc260556888@nixpkgs.nixlore.dev>
References: <56397@nixpkgs.nixlore.dev> <56397.rc260556888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56397#discussion_r260559206
X-GitHub-Login: hhm0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/cuetools/default.nix b/pkgs/tools/cd-dvd/cuetools/default.nix
> @@ -15,6 +15,10 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ bison flac flex id3v2 vorbis-tools ];
>  
> +  postInstall = ''

added, thanks for the suggestion!
