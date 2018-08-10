From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python.pkgs.pyls-black: init at 0.2.1
Date: Fri, 10 Aug 2018 12:20:38 +0000
Message-ID: <44869.rc209240328@nixpkgs.nixlore.dev>
In-Reply-To: <44869.patch.3ea430ca2a17@nixpkgs.nixlore.dev>
References: <44869@nixpkgs.nixlore.dev> <44869.patch.3ea430ca2a17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44869#discussion_r209240328
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyls-black/default.nix b/pkgs/development/python-modules/pyls-black/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "pyls-black";
> +  version = "0.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "rupert";
> +    repo = "pyls-black";

github because of https://github.com/rupert/pyls-black/blob/master/setup.py#L15
