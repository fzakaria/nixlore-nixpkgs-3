From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] openmoji-black,openmoji-color: init at 12.0.0
Date: Thu, 12 Aug 2021 09:29:11 +0000
Message-ID: <70177.rc687546217@nixpkgs.nixlore.dev>
In-Reply-To: <70177.patch.14a1a01c4e8e@nixpkgs.nixlore.dev>
References: <70177@nixpkgs.nixlore.dev> <70177.patch.14a1a01c4e8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70177#discussion_r687546217
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/scfbuild/default.nix b/pkgs/tools/misc/scfbuild/default.nix
> @@ -2,23 +2,17 @@
> [...]
> +    rev = "6d84339512a892972185d894704efa67dd82e87a";
> +    sha256 = "0wkyzkhshlax9rvdmn441gv87n9abfr0qqmgs8bkg9kbcjb4bhad";
>    };
>  
> -  patches = [
> -    # Convert to Python 3
> -    # https://github.com/13rac1/scfbuild/pull/19
> -    ./python-3.patch

Please delete the patch.
