From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libgit2: 0.25.1 -> 0.26.0
Date: Thu, 02 Nov 2017 18:23:11 +0000
Message-ID: <31119.rc148620583@nixpkgs.nixlore.dev>
In-Reply-To: <31119.patch.43934459fa82@nixpkgs.nixlore.dev>
References: <31119@nixpkgs.nixlore.dev> <31119.patch.43934459fa82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31119#discussion_r148620583
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -16229,24 +16229,13 @@ in {
>    };
>  
>    pygit2 = buildPythonPackage rec {

Could you move the expression to `python-modules`
