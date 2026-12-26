From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dasbus: fix version
Date: Sat, 26 Dec 2026 19:24:16 +0000
Message-ID: <604879.rc5062392051@nixpkgs.nixlore.dev>
In-Reply-To: <604879.rc5061956590@nixpkgs.nixlore.dev>
References: <604879@nixpkgs.nixlore.dev> <604879.rc5061956590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604879#discussion_r5062392051
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dasbus/default.nix b/pkgs/development/python-modules/dasbus/default.nix
> @@ -10,7 +10,7 @@
>  
>  buildPythonPackage {
>    pname = "dasbus";
> -  version = "unstable-11-10-2022";
> +  version = "1.7-2022-unstable-11-10";

Yeah idk what happened in my brain lol
