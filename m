From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlmap: 1.0.11 -> 1.1
Date: Wed, 16 Aug 2017 12:56:34 +0000
Message-ID: <28314.rc133440544@nixpkgs.nixlore.dev>
In-Reply-To: <28314.patch.e573c4ad9028@nixpkgs.nixlore.dev>
References: <28314@nixpkgs.nixlore.dev> <28314.patch.e573c4ad9028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28314#discussion_r133440544
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -21394,11 +21394,13 @@ in {
>    };
>  
>    sqlmap = buildPythonPackage {

Is it usable as a library? Otherwise I would move it out of `pythonPackages`.
