From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] calibre: 3.3.0 -> 3.5.0
Date: Fri, 28 Jul 2017 11:43:42 +0000
Message-ID: <27707.rc130071112@nixpkgs.nixlore.dev>
In-Reply-To: <27707.patch.adb9ede9f7d4@nixpkgs.nixlore.dev>
References: <27707@nixpkgs.nixlore.dev> <27707.patch.adb9ede9f7d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27707#discussion_r130071112
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2352,6 +2352,28 @@ in {
>      };
>    };
>  
> +  html5-parser = buildPythonPackage rec {

See the header of this file. Please move to a separate expression.
