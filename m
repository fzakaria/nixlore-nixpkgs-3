From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luajit_2_0, luajit_2_1: bump to 2020-03-20, GC64 mode switch
Date: Sun, 26 Apr 2020 06:39:02 +0000
Message-ID: <85483.rc415232393@nixpkgs.nixlore.dev>
In-Reply-To: <85483.patch.b67cbe5a2d5b@nixpkgs.nixlore.dev>
References: <85483@nixpkgs.nixlore.dev> <85483.patch.b67cbe5a2d5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85483#discussion_r415232393
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/luajit/2.1.nix b/pkgs/development/interpreters/luajit/2.1.nix
> @@ -1,7 +1,8 @@
> [...]
>  callPackage ./default.nix {
>    inherit self;
> -  version = "2.1.0-beta3";
> +  version = "2.1.0-2020-03-20";
> +  rev = "9143e86";
>    isStable = false;
> -  sha256 = "1hyrhpkwjqsv54hnnx4cl8vk44h9d6c9w0fz1jfjz00w255y7lhs";
> +  sha256 = "0j0071ziih51xvcs6ng5qcc0lv6xiscd619daq1qga84fm17jzli";

```
hash mismatch in fixed-output derivation '/nix/store/qinvy6rqzgc1797gi2rarbd1jcdamd8s-source':
  wanted: sha256-kX55QnUEqYcDVi0F05iO3WwKGMPlWaPZ7qHAGH84AEg=
  got:    sha256-CxzQosmGE2Do5XpZL6vCakJz5p77A9FLlqaVM0D2gf8=
```
(no idea why)
