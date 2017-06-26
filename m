From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python-gflags: 2.0 -> 3.1.1
Date: Mon, 26 Jun 2017 07:20:09 +0000
Message-ID: <26858.rc123940584@nixpkgs.nixlore.dev>
In-Reply-To: <26858.patch.cd1e300139f9@nixpkgs.nixlore.dev>
References: <26858@nixpkgs.nixlore.dev> <26858.patch.cd1e300139f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26858#discussion_r123940584
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11607,15 +11607,17 @@ in {
>  
>  
>    gflags = buildPythonPackage rec {

can you also move this expression to `python-modules`?
