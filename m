From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fontconfig for Android Studio
Date: Fri, 30 Dec 2016 20:04:05 +0000
Message-ID: <21462.rc94254596@nixpkgs.nixlore.dev>
In-Reply-To: <21462.patch.4b3f79b3ca0f@nixpkgs.nixlore.dev>
References: <21462@nixpkgs.nixlore.dev> <21462.patch.4b3f79b3ca0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21462#discussion_r94254596
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -12246,19 +12246,10 @@ in
> [...]
> -  # To use Oracle JDK add an override to ~/.nixpkgs/config.nix:
> -  # {
> -  #   packageOverrides = pkgs: {
> -  #     android-studio = pkgs.android-studio.override {
> -  #       jdk = pkgs.oraclejdk8;
> -  #     };
> -  #   };
> -  # }

Why delete this comment?
