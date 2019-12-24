From: "Scriptkiddi" <Scriptkiddi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Py3 adb shell
Date: Tue, 24 Dec 2019 00:06:41 +0000
Message-ID: <76260.rc361030109@nixpkgs.nixlore.dev>
In-Reply-To: <76260.rc360939680@nixpkgs.nixlore.dev>
References: <76260@nixpkgs.nixlore.dev> <76260.rc360939680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76260#discussion_r361030109
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -935,7 +935,7 @@ in {
>  
>    proglog = callPackage ../development/python-modules/proglog { };
>  
> -  pure-python-adb-homeassistant = callPackage ../development/python-modules/pure-python-adb-homeassistant { };
> +  pure-python-adb = callPackage ../development/python-modules/pure-python-adb { };

I did it the other way around since pure-python-adb-homeassistant is the wrong package name
