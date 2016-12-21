From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Worldengine
Date: Wed, 21 Dec 2016 13:48:18 +0000
Message-ID: <21321.rc93439953@nixpkgs.nixlore.dev>
In-Reply-To: <21321.rc93432527@nixpkgs.nixlore.dev>
References: <21321@nixpkgs.nixlore.dev> <21321.rc93432527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21321#discussion_r93439953
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -12171,7 +12171,6 @@ in {
>  
>    google_apputils = buildPythonPackage rec {
>      name = "google-apputils-0.4.1";
> -    disabled = isPy3k;

Does the duplicated removal generate a conflict and I need to remove it or git handles it?
