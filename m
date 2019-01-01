From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] patchbay, patchwork: init with appimage-run
Date: Tue, 01 Jan 2019 22:23:22 +0000
Message-ID: <53156.rc244649350@nixpkgs.nixlore.dev>
In-Reply-To: <53156.patch.b247c450d983@nixpkgs.nixlore.dev>
References: <53156@nixpkgs.nixlore.dev> <53156.patch.b247c450d983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53156#discussion_r244649350
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4774,6 +4774,10 @@ in
>  
>    patchage = callPackage ../applications/audio/patchage { };
>  
> +  patchbay = callPackage ../applications/networking/ssb/patchbay { };
> +
> +  patchwork = callPackage ../applications/networking/ssb/patchwork { };

I think that the "patchwork" attribute name should be reserved for (not yet packaged) https://en.wikipedia.org/wiki/Patchwork_(software)
