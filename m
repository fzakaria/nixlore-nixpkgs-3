From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.litex, python3Packages.litedram: init at 2026.08
Date: Fri, 01 Jan 2027 17:43:19 +0000
Message-ID: <590718.rc5118003494@nixpkgs.nixlore.dev>
In-Reply-To: <590718.patch.e33e1a2f38c8@nixpkgs.nixlore.dev>
References: <590718@nixpkgs.nixlore.dev> <590718.patch.e33e1a2f38c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590718#discussion_r5118003494
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101174319.J66NblrZvj9NXTJHvh42EB7ETmildHQT7f9YqPlEqtc@z>

> diff --git a/pkgs/development/python-modules/litedram/default.nix b/pkgs/development/python-modules/litedram/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  lib,
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  fetchpatch,
> +  setuptools,
> +  litex,
> +  pyyaml,
> +  pytestCheckHook,

```suggestion

  # build-system
  setuptools,
  
  # dependencies
  litex,
  pyyaml,
  
  # tests
  pytestCheckHook,
```
