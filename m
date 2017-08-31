From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kupfer: init at 319
Date: Thu, 31 Aug 2017 17:56:14 +0000
Message-ID: <28719.rc136404821@nixpkgs.nixlore.dev>
In-Reply-To: <28719.patch.8a0ad9d14635@nixpkgs.nixlore.dev>
References: <28719@nixpkgs.nixlore.dev> <28719.patch.8a0ad9d14635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28719#discussion_r136404821
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kupfer/default.nix b/pkgs/applications/misc/kupfer/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  doCheck = false; # no tests
> +
> +  meta = with stdenv.lib; {
> +    description = "A smart, quick launcher";
> +    homepage    = "https://kupferlauncher.github.io/";
> +    license     = licenses.gpl3;
> +    platforms   = platforms.linux;

Do you want to maintain this package?
