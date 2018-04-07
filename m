From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.ewmh: init at 0.1.6
Date: Sat, 07 Apr 2018 05:32:29 +0000
Message-ID: <38532.rc179909076@nixpkgs.nixlore.dev>
In-Reply-To: <38532.patch.1d0bff83d9f8@nixpkgs.nixlore.dev>
References: <38532@nixpkgs.nixlore.dev> <38532.patch.1d0bff83d9f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38532#discussion_r179909076
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -233,6 +233,10 @@ in {
>  
>    email_validator = callPackage ../development/python-modules/email-validator { };
>  
> +  ewmh = callPackage ../development/python-modules/ewmh {
> +    python-xlib = self.xlib;

drop this
