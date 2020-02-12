From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlab: 1.9.0 -> 1.10.0
Date: Wed, 12 Feb 2020 09:42:28 +0000
Message-ID: <79885.rc378137441@nixpkgs.nixlore.dev>
In-Reply-To: <79885.patch.36853bfd6520@nixpkgs.nixlore.dev>
References: <79885@nixpkgs.nixlore.dev> <79885.patch.36853bfd6520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79885#discussion_r378137441
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/texlab/default.nix b/pkgs/development/tools/misc/texlab/default.nix
> @@ -1,23 +1,21 @@
>  { stdenv
>  , rustPlatform
>  , fetchFromGitHub
> -, nodejs

Good catch!
