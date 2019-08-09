From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slrn: 1.0.2 -> 1.0.3a
Date: Fri, 09 Aug 2019 01:36:39 +0000
Message-ID: <66355.rc312302837@nixpkgs.nixlore.dev>
In-Reply-To: <66355.patch.62b59bdf2d17@nixpkgs.nixlore.dev>
References: <66355@nixpkgs.nixlore.dev> <66355.patch.62b59bdf2d17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66355#discussion_r312302837
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/newsreaders/slrn/default.nix b/pkgs/applications/networking/newsreaders/slrn/default.nix
> @@ -1,14 +1,13 @@
>  { stdenv, fetchurl
>  , slang, ncurses, openssl }:
>  
> -let version = "1.0.2"; in
> -
>  stdenv.mkDerivation {

```suggestion
stdenv.mkDerivation rec {
```
