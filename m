From: "pedropombeiro" <pedropombeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nsis: init at 3.04
Date: Thu, 07 Mar 2019 20:10:54 +0000
Message-ID: <56990.rc263548378@nixpkgs.nixlore.dev>
In-Reply-To: <56990.rc263521213@nixpkgs.nixlore.dev>
References: <56990@nixpkgs.nixlore.dev> <56990.rc263521213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56990#discussion_r263548378
X-GitHub-Login: pedropombeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23332,4 +23332,5 @@ in
>      stdenv = crossLibcStdenv;
>    };
>  
> +  nsis = callPackage ../development/tools/nsis { };

Wasn't aware of that, thanks!
