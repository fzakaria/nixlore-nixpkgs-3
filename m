From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update vdirsyncer
Date: Tue, 09 Jan 2018 13:12:53 +0000
Message-ID: <33052.rc160402540@nixpkgs.nixlore.dev>
In-Reply-To: <33052.rc160387005@nixpkgs.nixlore.dev>
References: <33052@nixpkgs.nixlore.dev> <33052.rc160387005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33052#discussion_r160402540
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vdirsyncer/default.nix b/pkgs/tools/misc/vdirsyncer/default.nix
> @@ -1,17 +1,17 @@
> [...]
>  # Packaging documentation at:
>  # https://github.com/untitaker/vdirsyncer/blob/master/docs/packaging.rst
>  let
>    pythonPackages = python3Packages;
>  in
>  pythonPackages.buildPythonApplication rec {
> -  version = "0.16.3";
> +  version = "0.17.0a1";

Feel free to leave this unmerged (even after the remaining issues with this PR are solved) until I can bump to a new stable release (if there is any).
