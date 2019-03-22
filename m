From: "biggs" <biggs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update python.section.md
Date: Fri, 22 Mar 2019 22:32:29 +0000
Message-ID: <57883.rc268358745@nixpkgs.nixlore.dev>
In-Reply-To: <57883.rc266761311@nixpkgs.nixlore.dev>
References: <57883@nixpkgs.nixlore.dev> <57883.rc266761311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57883#discussion_r268358745
X-GitHub-Login: biggs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -188,6 +188,7 @@ building Python libraries is `buildPythonPackage`. Let's see how we can build th
>  ```nix
>  { lib, buildPythonPackage, fetchPypi }:
>  
> +let
>    toolz = buildPythonPackage rec {

Fixed this.
