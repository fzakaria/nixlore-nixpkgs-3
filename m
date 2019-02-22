From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-telegram: 0.4.0.post1 -> 0.5.0
Date: Fri, 22 Feb 2019 15:55:48 +0000
Message-ID: <56193.rc259400235@nixpkgs.nixlore.dev>
In-Reply-To: <56193.patch.3fa5e2bab6b1@nixpkgs.nixlore.dev>
References: <56193@nixpkgs.nixlore.dev> <56193.patch.3fa5e2bab6b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56193#discussion_r259400235
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mautrix-telegram/default.nix b/pkgs/servers/mautrix-telegram/default.nix
> @@ -1,30 +1,18 @@
> [...]
>    pname = "mautrix-telegram";
> -  version = "0.4.0.post1";
> +  version = "0.5.0-rc3";
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "7a51e55a7f362013ce1cce7d850c65dc8d4651dd05c63004429bc521b461d029";
> +  src = fetchFromGitHub {

Why not fetchPypi?
