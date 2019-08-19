From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Use upstream units for mdadm
Date: Mon, 19 Aug 2019 00:18:46 +0000
Message-ID: <65376.rc315009760@nixpkgs.nixlore.dev>
In-Reply-To: <65376.patch.717b8b3219e0@nixpkgs.nixlore.dev>
References: <65376@nixpkgs.nixlore.dev> <65376.patch.717b8b3219e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65376#discussion_r315009760
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -497,11 +498,14 @@ in
>        '';
>      };
>  
> -    systemd.generator-packages = mkOption {

We would need a changelog entry for that, explaining people should use `systemd.packages` instead.
