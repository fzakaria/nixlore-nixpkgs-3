From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nsis: init at 3.04
Date: Thu, 07 Mar 2019 18:57:34 +0000
Message-ID: <56990.rc263521213@nixpkgs.nixlore.dev>
In-Reply-To: <56990.patch.f875b1c6f2a9@nixpkgs.nixlore.dev>
References: <56990@nixpkgs.nixlore.dev> <56990.patch.f875b1c6f2a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56990#discussion_r263521213
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23332,4 +23332,5 @@ in
>      stdenv = crossLibcStdenv;
>    };
>  
> +  nsis = callPackage ../development/tools/nsis { };

You put this in the very end of all-packages. There is an appropriate section:
https://github.com/NixOS/nixpkgs/blob/198b7ea83ad53fbb679768675b23978b0d090c95/pkgs/top-level/all-packages.nix#L8296
