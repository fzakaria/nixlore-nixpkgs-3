From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] bftools: init at 5.9.2
Date: Thu, 10 Jan 2019 19:40:03 +0000
Message-ID: <53769.rc246895313@nixpkgs.nixlore.dev>
In-Reply-To: <53769.patch.40a2e4ff428b@nixpkgs.nixlore.dev>
References: <53769@nixpkgs.nixlore.dev> <53769.patch.40a2e4ff428b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53769#discussion_r246895313
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -964,6 +964,8 @@ in
>  
>    bfr = callPackage ../tools/misc/bfr { };
>  
> +  bftools = callPackage ../applications/science/biology/bftools { };

In principle there is whole section for SCIENCE/BIOLOGY down there:
https://github.com/NixOS/nixpkgs/blob/6bc8a6621296d073974c4537933b53aa029edde5/pkgs/top-level/all-packages.nix#L21415
