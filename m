From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] falkon: enable qtwayland
Date: Tue, 06 Nov 2018 00:34:30 +0000
Message-ID: <49806.rc230965316@nixpkgs.nixlore.dev>
In-Reply-To: <49806.rc230926963@nixpkgs.nixlore.dev>
References: <49806@nixpkgs.nixlore.dev> <49806.rc230926963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49806#discussion_r230965316
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/falkon/default.nix b/pkgs/applications/networking/browsers/falkon/default.nix
> @@ -21,8 +24,8 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [
>      libpthreadstubs libxcb libXdmcp
> +    qtsvg qttools qtwebengine qtx11extras qtwayland

Thanks. I changed this, but it doesn't seem to be activating on my system, despite me running NixOS on an x64 processor? Or I didn't add it correctly, but I followed the pattern I saw in other files.
