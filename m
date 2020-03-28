From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msmtp: adding texinfo to buildInputs
Date: Sat, 28 Mar 2020 11:39:50 +0000
Message-ID: <83497.rc399652533@nixpkgs.nixlore.dev>
In-Reply-To: <83497.rc399611341@nixpkgs.nixlore.dev>
References: <83497@nixpkgs.nixlore.dev> <83497.rc399611341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83497#discussion_r399652533
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/msmtp/default.nix b/pkgs/applications/networking/msmtp/default.nix
> @@ -20,7 +20,7 @@ in stdenv.mkDerivation rec {
>      ./paths.patch
>    ];
>  
> -  buildInputs = [ gnutls gsasl libidn2 ]
> +  buildInputs = [ gnutls gsasl libidn2 texinfo ]

Done
