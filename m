From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python.pkgs.ptyprocess: 0.5 -> 0.5.2
Date: Thu, 01 Feb 2018 09:59:55 +0000
Message-ID: <34487.rc165305705@nixpkgs.nixlore.dev>
In-Reply-To: <34487.rc165303035@nixpkgs.nixlore.dev>
References: <34487@nixpkgs.nixlore.dev> <34487.rc165303035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34487#discussion_r165305705
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ptyprocess/default.nix b/pkgs/development/python-modules/ptyprocess/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "ptyprocess";
> +  version = "0.5.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256= "e64193f0047ad603b71f202332ab5527c5e52aa7c8b609704fc28c0dc20c4365";

I must be blind. Where did you find sha256? I only see md5
