From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3-wk-switch: 2017-08-21 -> 2019-05-10
Date: Sat, 11 May 2019 08:17:30 +0000
Message-ID: <61246.rc283087234@nixpkgs.nixlore.dev>
In-Reply-To: <61246.patch.9bc4c1c3118e@nixpkgs.nixlore.dev>
References: <61246@nixpkgs.nixlore.dev> <61246.patch.9bc4c1c3118e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61246#discussion_r283087234
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/wk-switch.nix b/pkgs/applications/window-managers/i3/wk-switch.nix
> @@ -1,18 +1,17 @@
> -{ stdenv, fetchFromGitHub, python2Packages }:
> +{ stdenv, fetchFromGitHub, python3Packages }:
>  
> -python2Packages.buildPythonApplication rec {
> +python3Packages.buildPythonApplication rec {
>    pname = "i3-wk-switch";
> -  version = "2017-08-21";
> +  version = "2018-05-10";

```suggestion
  version = "2019-05-10";
```
