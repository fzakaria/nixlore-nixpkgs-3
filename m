From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Configuration file formats for JSON, INI, YAML and TOML
Date: Wed, 29 Jul 2020 13:03:24 +0000
Message-ID: <75584.rc462280578@nixpkgs.nixlore.dev>
In-Reply-To: <75584.patch.b6c540a87cf4@nixpkgs.nixlore.dev>
References: <75584@nixpkgs.nixlore.dev> <75584.patch.b6c540a87cf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75584#discussion_r462280578
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/default.nix b/pkgs/pkgs-lib/default.nix
> @@ -0,0 +1,11 @@
> +# pkgs-lib is for things that should be in lib, but can't beceause

```suggestion
# pkgs-lib is for functions that can't be in lib, because
```
