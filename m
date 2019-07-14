From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kak-lsp: init at 6.2.1
Date: Sun, 14 Jul 2019 16:34:34 +0000
Message-ID: <64617.rc303251847@nixpkgs.nixlore.dev>
In-Reply-To: <64617.patch.4f156a4d7284@nixpkgs.nixlore.dev>
References: <64617@nixpkgs.nixlore.dev> <64617.patch.4f156a4d7284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64617#discussion_r303251847
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/kak-lsp/default.nix b/pkgs/tools/misc/kak-lsp/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, fetchFromGitHub, rustPlatform }:

```suggestion
{stdenv, lib, fetchFromGitHub, rustPlatform }:
```

fix eval
