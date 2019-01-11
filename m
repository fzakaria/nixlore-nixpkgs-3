From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-synapse: 0.34.0.1 -> 0.34.1.1
Date: Fri, 11 Jan 2019 11:57:06 +0000
Message-ID: <53797.rc247091315@nixpkgs.nixlore.dev>
In-Reply-To: <53797.patch.06c08984ae03@nixpkgs.nixlore.dev>
References: <53797@nixpkgs.nixlore.dev> <53797.patch.06c08984ae03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53797#discussion_r247091315
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysaml2/default.nix b/pkgs/development/python-modules/pysaml2/default.nix
> @@ -1,60 +1,20 @@
> [...]
> -  buildInputs = [ Mako pytest memcached pymongo mongodict pkgs.xmlsec ];
> -
> -  preConfigure = ''
> -    sed -i 's/pymongo==3.0.1/pymongo/' setup.py
> -  '';
> -
> -  # 16 failed, 427 passed, 17 error in 88.85 seconds
>    doCheck = false;

Please try enabling them again.
