From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Enable OCR for ccextractor
Date: Fri, 15 Jan 2021 00:16:38 +0000
Message-ID: <76534.rc557782206@nixpkgs.nixlore.dev>
In-Reply-To: <76534.patch.65256c699b4e@nixpkgs.nixlore.dev>
References: <76534@nixpkgs.nixlore.dev> <76534.patch.65256c699b4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76534#discussion_r557782206
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/ccextractor/default.nix b/pkgs/applications/video/ccextractor/default.nix
> @@ -1,5 +1,8 @@
>  { stdenv, fetchFromGitHub, pkgconfig, cmake

```suggestion
{ stdenv, lib, fetchFromGitHub, pkg-config, cmake
```
