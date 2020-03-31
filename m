From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pythonPackages.pyscf: init at 1.7.1
Date: Tue, 31 Mar 2020 14:46:40 +0000
Message-ID: <78872.rc400973052@nixpkgs.nixlore.dev>
In-Reply-To: <78872.rc399493215@nixpkgs.nixlore.dev>
References: <78872@nixpkgs.nixlore.dev> <78872.rc399493215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78872#discussion_r400973052
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
> @@ -1,57 +1,143 @@
> [...]
> +, nose
> +, nose-exclude
>  }:
>  
>  buildPythonPackage rec {
>    pname = "pyscf";
> -  version = "1.7.0";
> +  version = "1.6.6";

Yes, that was a mistake. Was testing if lowering version helped.
