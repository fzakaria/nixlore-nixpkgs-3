From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitmath: init at 1.3.1.2
Date: Tue, 10 Apr 2018 11:42:38 +0000
Message-ID: <37462.rc180388359@nixpkgs.nixlore.dev>
In-Reply-To: <37462.patch.0b919d47657a@nixpkgs.nixlore.dev>
References: <37462@nixpkgs.nixlore.dev> <37462.patch.0b919d47657a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37462#discussion_r180388359
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11480,6 +11482,9 @@ in {
>  
>    progressbar2 = callPackage ../development/python-modules/progressbar2 { };
>  
> +  progressbar231 = callPackage ../development/python-modules/progressbar231 { };
> +  progressbar33 = callPackage ../development/python-modules/progressbar33 { };

Please add an empty line.
