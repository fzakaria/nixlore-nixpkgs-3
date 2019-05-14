From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adafruit-ampy: init at 1.0.7
Date: Tue, 14 May 2019 19:09:18 +0000
Message-ID: <61495.rc283956243@nixpkgs.nixlore.dev>
In-Reply-To: <61495.patch.e5b4f6f4ed46@nixpkgs.nixlore.dev>
References: <61495@nixpkgs.nixlore.dev> <61495.patch.e5b4f6f4ed46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61495#discussion_r283956243
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -447,6 +447,8 @@ in
>  
>    actkbd = callPackage ../tools/system/actkbd { };
>  
> +  adafruit-ampy = python3.pkgs.callPackage ../tools/misc/adafruit-ampy { };

and a plain `callPackage` here
