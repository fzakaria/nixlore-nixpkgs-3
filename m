From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qiskit: 0.5.7 -> 0.6.1
Date: Wed, 10 Oct 2018 21:16:05 +0000
Message-ID: <48152.rc224244512@nixpkgs.nixlore.dev>
In-Reply-To: <48152.patch.355fa854f741@nixpkgs.nixlore.dev>
References: <48152@nixpkgs.nixlore.dev> <48152.patch.355fa854f741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48152#discussion_r224244512
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qasm2image/default.nix b/pkgs/development/python-modules/qasm2image/default.nix
> @@ -12,13 +12,13 @@
> [...]
>  buildPythonPackage rec {
>    pname = "qasm2image";
> -  version = "0.7.0";
> +  version = "0.8.0";
>  
>    src = fetchFromGitHub {
> -    owner = "nelimeee";
> +    owner = "pandaman64";

What's the reason for switching to a fork? It seems to be behind the original repo.
