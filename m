From: "afontaine" <afontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plexamp: init
Date: Tue, 21 Jul 2020 04:11:18 +0000
Message-ID: <85408.rc457824774@nixpkgs.nixlore.dev>
In-Reply-To: <85408.patch.f80df2f157e0@nixpkgs.nixlore.dev>
References: <85408@nixpkgs.nixlore.dev> <85408.patch.f80df2f157e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85408#discussion_r457824774
X-GitHub-Login: afontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/plexamp/default.nix b/pkgs/applications/audio/plexamp/default.nix
> @@ -0,0 +1,39 @@
> +{ lib, fetchurl, appimageTools, pkgs }:
> +
> +let
> +  pname = "plexamp";
> +  version = "3.0.3";

```suggestion
  version = "3.1.1";
```
