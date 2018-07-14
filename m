From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.scikitlearn: apply `max_iter` patch from scikitlearn master
Date: Sat, 14 Jul 2018 10:45:25 +0000
Message-ID: <43483.rc202512318@nixpkgs.nixlore.dev>
In-Reply-To: <43483.patch.2644a61e6c21@nixpkgs.nixlore.dev>
References: <43483@nixpkgs.nixlore.dev> <43483.patch.2644a61e6c21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43483#discussion_r202512318
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikitlearn/default.nix b/pkgs/development/python-modules/scikitlearn/default.nix
> @@ -14,6 +14,8 @@ buildPythonPackage rec {
>      sha256 = "5ca0ad32ee04abe0d4ba02c8d89d501b4e5e0304bdf4d45c2e9875a735b323a0";
>    };
>  
> +  patches = [ ./n_iter-should-be-less-than-max_iter-using-lbgfs.patch ];

Can you add a link to the appropriate commit?
