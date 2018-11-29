From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Feature/gcc ng
Date: Thu, 29 Nov 2018 00:20:57 +0000
Message-ID: <40637.rc237312841@nixpkgs.nixlore.dev>
In-Reply-To: <40637.patch.c323ec2f5475@nixpkgs.nixlore.dev>
References: <40637@nixpkgs.nixlore.dev> <40637.patch.c323ec2f5475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40637#discussion_r237312841
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/windows/pthread-w32/default.nix b/pkgs/os-specific/windows/pthread-w32/default.nix
> @@ -1,7 +1,7 @@
>  { fetchurl, stdenv, mingw_header, hostPlatform, buildPlatform }:

With the change below,
```suggestion
{ fetchurl, stdenv, mingw_header }:
```
