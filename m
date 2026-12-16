From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio{,-plugins}: move to by-name
Date: Wed, 16 Dec 2026 03:07:42 +0000
Message-ID: <601677.rc4940218531@nixpkgs.nixlore.dev>
In-Reply-To: <601677.patch.d88ab2dba1f3@nixpkgs.nixlore.dev>
References: <601677@nixpkgs.nixlore.dev> <601677.patch.d88ab2dba1f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601677#discussion_r4940218531
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216030742.Js-pFmxUmWexzHVsSunl1UN-ehJl2pVo2QWx_2_Up_w@z>

> diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins.nix b/pkgs/by-name/ob/obs-studio-plugin-set/plugins.nix
> @@ -0,0 +1,15 @@
> +{
> +  lib,
> +  callPackage,
> +}:
> +lib.packagesFromDirectoryRecursive {
> +  # Add the gaming team to every plugin in the set

```suggestion
  # Add the obs team to every plugin in the set
```
