From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rustpbx: init at 0.5.2-rc
Date: Mon, 14 Dec 2026 09:55:40 +0000
Message-ID: <599123.rc4911114842@nixpkgs.nixlore.dev>
In-Reply-To: <599123.patch.f58a93ef2233@nixpkgs.nixlore.dev>
References: <599123@nixpkgs.nixlore.dev> <599123.patch.f58a93ef2233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599123#discussion_r4911114842
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214095540.zDLLYeOF2GNTWk5fMqeOPa8-M853MWCNgREz6gZ0IFs@z>

> diff --git a/pkgs/by-name/ru/rustpbx/package.nix b/pkgs/by-name/ru/rustpbx/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  fetchFromGitHub,
> +  nix-update-script,
> +  sqlite,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "rustpbx";
> +  version = "0.5.2-rc";

```suggestion
  version = "0.5.2";
```

A recent release, https://github.com/restsend/rustpbx/releases/tag/0.5.2, has been made available.
