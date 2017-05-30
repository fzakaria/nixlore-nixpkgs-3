From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pytest-localserver: 0.3.5 -> 0.3.7
Date: Tue, 30 May 2017 13:44:38 +0000
Message-ID: <26238.rc119102146@nixpkgs.nixlore.dev>
In-Reply-To: <26238.patch.4fcc5c9cb5c9@nixpkgs.nixlore.dev>
References: <26238@nixpkgs.nixlore.dev> <26238.patch.4fcc5c9cb5c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26238#discussion_r119102146
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5281,11 +5281,11 @@ in {
>  
>    pytest-localserver = buildPythonPackage rec {
>      name = "pytest-localserver-${version}";

Can you move this expression to `pkgs/development/python-modules/pytest-localserver/default.nix`. See other files there on what to do with `pname`.
