From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pynacl: 0.3.0 -> 1.2.1
Date: Sun, 11 Feb 2018 00:43:17 +0000
Message-ID: <34826.rc167415557@nixpkgs.nixlore.dev>
In-Reply-To: <34826.patch.97982f264af9@nixpkgs.nixlore.dev>
References: <34826@nixpkgs.nixlore.dev> <34826.patch.97982f264af9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34826#discussion_r167415557
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynacl/default.nix b/pkgs/development/python-modules/pynacl/default.nix
> @@ -11,6 +11,12 @@ buildPythonPackage rec {
>      sha256 = "0z9i1z4hjzmp23igyhvg131gikbrr947506lwfb3fayf0agwfv8f";
>    };
>  
> +  #remove deadline from tests
> +  preCheck = ''

prePatch
and please link to the upstream issue in a comment
