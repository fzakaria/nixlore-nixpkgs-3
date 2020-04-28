From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xkcdpass: make available as application
Date: Tue, 28 Apr 2020 22:17:42 +0000
Message-ID: <85487.rc416957681@nixpkgs.nixlore.dev>
In-Reply-To: <85487.patch.39269244f156@nixpkgs.nixlore.dev>
References: <85487@nixpkgs.nixlore.dev> <85487.patch.39269244f156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85487#discussion_r416957681
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7474,6 +7474,8 @@ in
>  
>    xfstests = callPackage ../tools/misc/xfstests { };
>  
> +  xkcdpass = with pythonPackages; toPythonApplication xkcdpass;

Is this the right section in ``all-packages.nix`` for this?
