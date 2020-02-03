From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bs-platform: fix build on aarch64
Date: Mon, 03 Feb 2020 10:10:32 +0000
Message-ID: <79106.rc374016890@nixpkgs.nixlore.dev>
In-Reply-To: <79106.patch.56dcbc391acc@nixpkgs.nixlore.dev>
References: <79106@nixpkgs.nixlore.dev> <79106.patch.56dcbc391acc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79106#discussion_r374016890
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bs-platform/default.nix b/pkgs/development/compilers/bs-platform/default.nix
> @@ -4,14 +4,14 @@ let
>  in
>  (build-bs-platform {
>    inherit stdenv runCommand fetchFromGitHub ninja nodejs python3;
> -  version = "7.0.1";
> +  version = "7.1.0";

revert version bump:
```suggestion
  version = "7.0.1";
```
