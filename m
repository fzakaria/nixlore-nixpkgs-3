From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: init at 0.10.1
Date: Fri, 16 Aug 2019 21:54:49 +0000
Message-ID: <66730.rc314902778@nixpkgs.nixlore.dev>
In-Reply-To: <66730.patch.d90a2245d2bf@nixpkgs.nixlore.dev>
References: <66730@nixpkgs.nixlore.dev> <66730.patch.d90a2245d2bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66730#discussion_r314902778
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/starship/default.nix b/pkgs/tools/misc/starship/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, fetchFromGitHub, rustPlatform, pkgs }:

```suggestion
{ stdenv, fetchFromGitHub, rustPlatform, openssl, pkgconfig }:
```
