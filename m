From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-deb: init at 1.21.1
Date: Mon, 11 Nov 2019 18:14:46 +0000
Message-ID: <73230.rc344841917@nixpkgs.nixlore.dev>
In-Reply-To: <73230.patch.c154d4df142e@nixpkgs.nixlore.dev>
References: <73230@nixpkgs.nixlore.dev> <73230.patch.c154d4df142e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73230#discussion_r344841917
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/cargo-deb/default.nix b/pkgs/tools/package-management/cargo-deb/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchurl, runCommand, fetchFromGitHub, rustPlatform, Security }:

```suggestion
{ stdenv, fetchurl, fetchFromGitHub, rustPlatform, Security }:
```
