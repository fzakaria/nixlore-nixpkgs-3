From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-crypt: include man pages in output
Date: Tue, 16 Jul 2019 19:36:10 +0000
Message-ID: <64936.rc304084615@nixpkgs.nixlore.dev>
In-Reply-To: <64936.rc304079541@nixpkgs.nixlore.dev>
References: <64936@nixpkgs.nixlore.dev> <64936.rc304079541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64936#discussion_r304084615
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-crypt/default.nix b/pkgs/applications/version-management/git-and-tools/git-crypt/default.nix
> @@ -12,16 +12,25 @@ stdenv.mkDerivation rec {
>      inherit name;
>    };
>  
> +  nativeBuildInputs = [ libxslt ];

Serves me right for not having that enabled yet.  Fixed.
