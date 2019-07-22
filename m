From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] q: init at 1.7.1
Date: Mon, 22 Jul 2019 08:28:01 +0000
Message-ID: <64785.rc305726528@nixpkgs.nixlore.dev>
In-Reply-To: <64785.patch.f52f8bc20fdc@nixpkgs.nixlore.dev>
References: <64785@nixpkgs.nixlore.dev> <64785.patch.f52f8bc20fdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64785#discussion_r305726528
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5512,6 +5512,8 @@ in
>  
>    ocz-ssd-guru = callPackage ../tools/misc/ocz-ssd-guru { };
>  
> +  q = callPackage ../tools/misc/q { };

No single letter attributes. `q-text-as-data` instead.
