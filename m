From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gdcm: fix build with swig 4.5
Date: Tue, 29 Dec 2026 09:27:19 +0000
Message-ID: <601166.rc5084094004@nixpkgs.nixlore.dev>
In-Reply-To: <601166.rc4899991311@nixpkgs.nixlore.dev>
References: <601166@nixpkgs.nixlore.dev> <601166.rc4899991311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601166#discussion_r5084094004
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gd/gdcm/package.nix b/pkgs/by-name/gd/gdcm/package.nix
> @@ -2,6 +2,7 @@
>    lib,
>    stdenv,
>    fetchFromGitHub,
> +  fetchpatch,

we are back to fetchpatch https://github.com/NixOS/nixpkgs/pull/602592
