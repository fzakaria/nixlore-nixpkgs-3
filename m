From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_28: init at 1.28rc1
Date: Tue, 22 Dec 2026 05:34:49 +0000
Message-ID: <603867.rc5012208128@nixpkgs.nixlore.dev>
In-Reply-To: <603867.rc5011487930@nixpkgs.nixlore.dev>
References: <603867@nixpkgs.nixlore.dev> <603867.rc5011487930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603867#discussion_r5012208128
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6223,6 +6223,11 @@ with pkgs;
>      go = buildPackages.go_1_27;
>    };
>  
> +  go_1_28 = callPackage ../development/compilers/go/1.28.nix { };

So *that's* why that's there... yeah, if you don't mind, I would prefer checks be bypassed than continue that pattern.
