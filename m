From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update python.section.md
Date: Tue, 19 Mar 2019 07:44:51 +0000
Message-ID: <57883.rc266761311@nixpkgs.nixlore.dev>
In-Reply-To: <57883.patch.9827998119e9@nixpkgs.nixlore.dev>
References: <57883@nixpkgs.nixlore.dev> <57883.patch.9827998119e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57883#discussion_r266761311
X-GitHub-Login: FRidh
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

Might as well remove `toolz = ` instead.
