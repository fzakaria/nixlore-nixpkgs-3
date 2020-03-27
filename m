From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pythonPackages.pyscf: init at 1.7.1
Date: Fri, 27 Mar 2020 19:27:47 +0000
Message-ID: <78872.rc399493215@nixpkgs.nixlore.dev>
In-Reply-To: <78872.patch.a5e4fc6efaed@nixpkgs.nixlore.dev>
References: <78872@nixpkgs.nixlore.dev> <78872.patch.a5e4fc6efaed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78872#discussion_r399493215
X-GitHub-Login: jonringer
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

according to the diff, we are doing `1.7.0` -> `1.6.6`, which doesnt fit the title
