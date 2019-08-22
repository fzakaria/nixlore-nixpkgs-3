From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update: easyjson, quicktemplate, statik, qtchan, vlang
Date: Thu, 22 Aug 2019 18:06:36 +0000
Message-ID: <67236.rc316815306@nixpkgs.nixlore.dev>
In-Reply-To: <67236.patch.32ce5c3e35fa@nixpkgs.nixlore.dev>
References: <67236@nixpkgs.nixlore.dev> <67236.patch.32ce5c3e35fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67236#discussion_r316815306
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/qtchan/default.nix b/pkgs/applications/networking/browsers/qtchan/default.nix
> @@ -1,23 +1,16 @@
> -{ stdenv, fetchFromGitHub, fetchpatch, qt, makeWrapper }:
> +{ stdenv, fetchFromGitHub, qt, makeWrapper }:
>  
>  stdenv.mkDerivation rec {
>    name = "qtchan-${version}";

```suggestion
  pname = "qtchan";
```
