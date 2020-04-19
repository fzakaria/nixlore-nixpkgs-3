From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Afterburn module
Date: Sun, 19 Apr 2020 18:10:06 +0000
Message-ID: <68702.rc410959546@nixpkgs.nixlore.dev>
In-Reply-To: <68702@nixpkgs.nixlore.dev>
References: <68702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68702#discussion_r410959546
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/afterburn.nix b/nixos/modules/virtualisation/afterburn.nix
> @@ -0,0 +1,48 @@
> +{ config, pkgs, lib }:

```diff
-  { config, pkgs, lib }: 
+  { config, pkgs, lib, ... }:
```
