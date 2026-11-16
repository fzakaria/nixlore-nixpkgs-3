From: "vessd" <vessd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kimi-code: init at 2.4.0
Date: Mon, 16 Nov 2026 09:56:52 +0000
Message-ID: <556629.rc4584245222@nixpkgs.nixlore.dev>
In-Reply-To: <556629.patch.4f1f9ae7a8c3@nixpkgs.nixlore.dev>
References: <556629@nixpkgs.nixlore.dev> <556629.patch.4f1f9ae7a8c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556629#discussion_r4584245222
X-GitHub-Login: vessd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116095652.wybmNjfmbb7aKE7rtBlloKrt42OfOOTWxcIVBrUfuAA@z>

> diff --git a/pkgs/by-name/ki/kimi-code/package.nix b/pkgs/by-name/ki/kimi-code/package.nix
> @@ -0,0 +1,111 @@
> +{
> +  lib,
> +  stdenv,

```suggestion
  stdenvNoCC,
```

No C/C++ compiler is invoked. Matches several packages convention for pnpm-based JS/TS CLIs
