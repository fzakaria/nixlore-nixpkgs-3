From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libcsptr: init at 2.0.4
Date: Thu, 12 Jul 2018 11:28:40 +0000
Message-ID: <43385.rc202000899@nixpkgs.nixlore.dev>
In-Reply-To: <43385.patch.517c29935b6e@nixpkgs.nixlore.dev>
References: <43385@nixpkgs.nixlore.dev> <43385.patch.517c29935b6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43385#discussion_r202000899
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcsptr/default.nix b/pkgs/development/libraries/libcsptr/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    repo = "libcsptr";
> +    rev = "v${version}";
> +    sha256 = "0i1498h2i6zq3fn3zf3iw7glv6brn597165hnibgwccqa8sh3ich";
> +  };
> +
> +  nativeBuildInputs = [ cmake git ];
> +
> +  meta = with stdenv.lib; {

Please add yourself as a maintainer.
