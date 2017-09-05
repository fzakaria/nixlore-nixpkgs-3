From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] misc pkgs: Adjust Perl dependencies
Date: Tue, 05 Sep 2017 15:13:44 +0000
Message-ID: <28769.rc137018873@nixpkgs.nixlore.dev>
In-Reply-To: <28769.patch.04df64cf4114@nixpkgs.nixlore.dev>
References: <28769@nixpkgs.nixlore.dev> <28769.patch.04df64cf4114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28769#discussion_r137018873
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/autoconf/2.13.nix b/pkgs/development/tools/misc/autoconf/2.13.nix
> @@ -8,7 +8,8 @@ stdenv.mkDerivation rec {
>      sha256 = "07krzl4czczdsgzrrw9fiqx35xcf32naf751khg821g5pqv12qgh";
>    };
>  
> -  buildInputs = [m4 perl lzma];
> +  nativebuildInputs = [ lzma ];

typo
