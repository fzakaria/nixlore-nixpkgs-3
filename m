From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hplip: use mkPythonDerivation
Date: Thu, 27 Oct 2016 10:07:56 +0000
Message-ID: <19882.rc85305996@nixpkgs.nixlore.dev>
In-Reply-To: <19882.patch.d9c7a14c6ac8@nixpkgs.nixlore.dev>
References: <19882@nixpkgs.nixlore.dev> <19882.patch.d9c7a14c6ac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19882#discussion_r85305996
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/hplip/default.nix b/pkgs/misc/drivers/hplip/default.nix
> @@ -47,32 +47,27 @@ in
> [...]
> -    qt4
>    ];
>  
>    nativeBuildInputs = [
>      pkgconfig
>    ];
>  
> -  pythonPath = with pythonPackages; [

Is their still any use for`pythonPath` or is it safe to assume that any use of this is deprecated?
