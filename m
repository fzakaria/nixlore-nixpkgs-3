From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update vdirsyncer
Date: Tue, 09 Jan 2018 11:54:36 +0000
Message-ID: <33052.rc160387005@nixpkgs.nixlore.dev>
In-Reply-To: <33052.patch.adc045e5bb45@nixpkgs.nixlore.dev>
References: <33052@nixpkgs.nixlore.dev> <33052.patch.adc045e5bb45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33052#discussion_r160387005
X-GitHub-Login: FRidh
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

we typically do not have alpha's in Nixpkgs.
