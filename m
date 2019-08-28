From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcc: init at 5.5.1
Date: Wed, 28 Aug 2019 22:47:52 +0000
Message-ID: <67617.rc318823875@nixpkgs.nixlore.dev>
In-Reply-To: <67617.patch.b047ec51734c@nixpkgs.nixlore.dev>
References: <67617@nixpkgs.nixlore.dev> <67617.patch.b047ec51734c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67617#discussion_r318823875
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/kcc/default.nix b/pkgs/applications/graphics/kcc/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, mkDerivationWith, wrapQtAppsHook, python3Packages, p7zip, p7zipSupport ? true

```suggestion
{ lib, mkDerivationWith, python3Packages, p7zip, p7zipSupport ? true
```
