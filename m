From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Chili sddm theme
Date: Sun, 21 Apr 2019 17:18:27 +0000
Message-ID: <59016.rc277175518@nixpkgs.nixlore.dev>
In-Reply-To: <59016.patch.77698567dbc6@nixpkgs.nixlore.dev>
References: <59016@nixpkgs.nixlore.dev> <59016.patch.77698567dbc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59016#discussion_r277175518
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -147,6 +147,8 @@ in
>  
>    castxml = callPackage ../development/tools/castxml { };
>  
> +  chili-sddm-theme = libsForQt5.callPackage ../misc/themes/sddm/chili {};

It should be further down in the `### DATA` section
