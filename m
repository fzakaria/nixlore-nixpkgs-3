From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catfish: 1.4.10 -> 1.4.11
Date: Sun, 22 Dec 2019 21:34:48 +0000
Message-ID: <76183.rc360730088@nixpkgs.nixlore.dev>
In-Reply-To: <76183.rc360729365@nixpkgs.nixlore.dev>
References: <76183@nixpkgs.nixlore.dev> <76183.rc360729365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76183#discussion_r360730088
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/applications/catfish/default.nix b/pkgs/desktops/xfce/applications/catfish/default.nix
> @@ -4,14 +4,14 @@
>  }:
>  
>  pythonPackages.buildPythonApplication rec {
> +  pname = "catfish";
>    majorver = "1.4";
> -  minorver = "10";
> +  minorver = "11";

Done.
