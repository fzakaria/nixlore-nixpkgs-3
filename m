From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Use upstream units for mdadm
Date: Mon, 19 Aug 2019 07:04:08 +0000
Message-ID: <65376.rc315062671@nixpkgs.nixlore.dev>
In-Reply-To: <65376.rc315009760@nixpkgs.nixlore.dev>
References: <65376@nixpkgs.nixlore.dev> <65376.rc315009760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65376#discussion_r315062671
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

Won't https://github.com/NixOS/nixpkgs/pull/65376/commits/717b8b3219e0a207e16e28f828f88060b0477d0b#diff-94706aabdc6412bb34118f0202004761R224 this be enough?
