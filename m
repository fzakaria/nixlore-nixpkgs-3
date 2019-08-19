From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Use upstream units for mdadm
Date: Mon, 19 Aug 2019 10:25:48 +0000
Message-ID: <65376.rc315140667@nixpkgs.nixlore.dev>
In-Reply-To: <65376.rc315009760@nixpkgs.nixlore.dev>
References: <65376@nixpkgs.nixlore.dev> <65376.rc315009760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65376#discussion_r315140667
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -497,11 +498,14 @@ in
>        '';
>      };
>  
> -    systemd.generator-packages = mkOption {

Done in 9b30cf0cb4c0722ea1f2b85e5cb5b334d8516dc3
