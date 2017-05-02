From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsmi: init at 0.5.0
Date: Tue, 02 May 2017 14:15:09 +0000
Message-ID: <25433.rc114328039@nixpkgs.nixlore.dev>
In-Reply-To: <25433.patch.6f430787cd6b@nixpkgs.nixlore.dev>
References: <25433@nixpkgs.nixlore.dev> <25433.patch.6f430787cd6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25433#discussion_r114328039
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2578,6 +2578,8 @@ with pkgs;
>  
>    libcpuid = callPackage ../tools/misc/libcpuid { };
>  
> +  libsmi = callPackage ../tools/misc/libsmi { };

Libraries typically go under `development/libraries`.
