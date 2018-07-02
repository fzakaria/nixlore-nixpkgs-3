From: "sergei-mironov" <sergei-mironov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mxnet: 1.1.0 -> 1.2.0
Date: Mon, 02 Jul 2018 22:35:35 +0000
Message-ID: <42807.rc199639866@nixpkgs.nixlore.dev>
In-Reply-To: <42807.rc199363497@nixpkgs.nixlore.dev>
References: <42807@nixpkgs.nixlore.dev> <42807.rc199363497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42807#discussion_r199639866
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -14585,6 +14587,17 @@ in {
>  
>    typing = callPackage ../development/python-modules/typing { };
>  
> +  typing-extensions = buildPythonPackage rec {

Do you mean there is a conflict with some newer version of nixpkgs?
