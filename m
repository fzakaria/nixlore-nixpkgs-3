From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] fitnesstrax: init at 0.1.0
Date: Fri, 27 Mar 2020 18:24:02 +0000
Message-ID: <83336.rc399459764@nixpkgs.nixlore.dev>
In-Reply-To: <83336.patch.172634c16791@nixpkgs.nixlore.dev>
References: <83336@nixpkgs.nixlore.dev> <83336.patch.172634c16791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83336#discussion_r399459764
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -947,6 +947,8 @@ in
>  
>    libfx2 = with python3Packages; toPythonApplication fx2;
>  
> +  fitnesstrax = callPackage ../applications/misc/fitnesstrax/default.nix { pkgs = pkgs; };

```suggestion
  fitnesstrax = callPackage ../applications/misc/fitnesstrax/default.nix { };
```
