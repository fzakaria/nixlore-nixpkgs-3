From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fix firefox sync-server
Date: Thu, 27 Dec 2018 15:20:09 +0000
Message-ID: <52654.rc244172006@nixpkgs.nixlore.dev>
In-Reply-To: <52654.patch.684f926f6dee@nixpkgs.nixlore.dev>
References: <52654@nixpkgs.nixlore.dev> <52654.patch.684f926f6dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52654#discussion_r244172006
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mozsvc/default.nix b/pkgs/development/python-modules/mozsvc/default.nix
> @@ -1,32 +1,27 @@
> [...]
> -  });
> -
>    doCheck = false; # lazy packager
>    propagatedBuildInputs = [ pyramid simplejson konfig ];
>  
>    meta = with stdenv.lib; {
> -    homepage = https://github.com/mozilla-services/mozservices;
> +    homepage = "https://github.com/mozilla-services/mozservices";

no quotes
