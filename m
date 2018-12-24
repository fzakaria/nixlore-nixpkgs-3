From: "PsyanticY" <PsyanticY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pipreqs: init at 0.4.9 | pythonPackage.yarg: init at 0.1.9
Date: Mon, 24 Dec 2018 23:47:18 +0000
Message-ID: <52647.rc243862236@nixpkgs.nixlore.dev>
In-Reply-To: <52647.rc243731971@nixpkgs.nixlore.dev>
References: <52647@nixpkgs.nixlore.dev> <52647.rc243731971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52647#discussion_r243862236
X-GitHub-Login: PsyanticY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -744,6 +744,8 @@ in {
>  
>    webapp2 = callPackage ../development/python-modules/webapp2 { };
>  
> +  yarg = callPackage ../development/python-modules/yarg { };

@dotlambda  true didn't see the one after `pyunbound`.
