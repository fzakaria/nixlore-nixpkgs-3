From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] munt: init at 2.3.0
Date: Tue, 09 Apr 2019 13:07:00 +0000
Message-ID: <59027.rc273480677@nixpkgs.nixlore.dev>
In-Reply-To: <59027.patch.465aea8603c6@nixpkgs.nixlore.dev>
References: <59027@nixpkgs.nixlore.dev> <59027.patch.465aea8603c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59027#discussion_r273480677
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4431,6 +4431,9 @@ in
>  
>    munge = callPackage ../tools/security/munge { };
>  
> +  munt = libsForQt5.callPackage ../applications/audio/munt { };
> +  munt_lv2 = callPackage ../applications/audio/munt/lv2.nix { };

Wouldn't it be better to use `munt-lv2`?
