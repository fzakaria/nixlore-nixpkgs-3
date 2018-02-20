From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulseaudio-dlna
Date: Tue, 20 Feb 2018 22:10:18 +0000
Message-ID: <35245.rc169476824@nixpkgs.nixlore.dev>
In-Reply-To: <35245.patch.583ce2b1a95c@nixpkgs.nixlore.dev>
References: <35245@nixpkgs.nixlore.dev> <35245.patch.583ce2b1a95c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35245#discussion_r169476824
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11319,6 +11319,38 @@ in {
>      };
>    });
>  
> +  notify2 = buildPythonPackage rec  {

Please add this to a dedicated file in `python-modules` and add a reference here with callPackages as described in the header of this file.
