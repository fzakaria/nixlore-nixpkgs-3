From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Rust 1.20.0
Date: Fri, 13 Oct 2017 10:11:25 +0000
Message-ID: <30088.rc144515374@nixpkgs.nixlore.dev>
In-Reply-To: <30088.rc144387626@nixpkgs.nixlore.dev>
References: <30088@nixpkgs.nixlore.dev> <30088.rc144387626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30088#discussion_r144515374
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6180,33 +6180,9 @@ with pkgs;
> [...]
> -     };
> -  });
> -
> -  cargo = rust.cargo;
> -  rustc = rust.rustc;
> -
> -  cargo-edit = callPackage ../tools/package-management/cargo-edit { };
> +  # For beta and nightly releases use the nixpkgs-mozilla overlay

Good idea. Do you have an example implementation?
