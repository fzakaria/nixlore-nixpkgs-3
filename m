From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.asyncssh: init at 1.13.0
Date: Tue, 15 May 2018 21:59:09 +0000
Message-ID: <40527.rc188449534@nixpkgs.nixlore.dev>
In-Reply-To: <40527.rc188187500@nixpkgs.nixlore.dev>
References: <40527@nixpkgs.nixlore.dev> <40527.rc188187500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40527#discussion_r188449534
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asyncssh/default.nix b/pkgs/development/python-modules/asyncssh/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +, bcrypt, libsodium, libnacl, nettle, pyopenssl }:
> +
> +buildPythonPackage rec {
> +  pname = "asyncssh";
> +  version = "1.12.2";
> +  disabled = pythonOlder "3.4";
> +
> +  doCheck = true;

Thoroughly dropped
