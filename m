From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] resholve: init at 0.4.0
Date: Mon, 04 Jan 2021 01:56:25 +0000
Message-ID: <85827.rc551086708@nixpkgs.nixlore.dev>
In-Reply-To: <85827.rc551080547@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev> <85827.rc551080547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827#discussion_r551086708
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6971,6 +6971,8 @@ in
>  
>    rescuetime = libsForQt5.callPackage ../applications/misc/rescuetime { };
>  
> +  resholve = recurseIntoAttrs (callPackage ../development/misc/resholve { });

changed local
