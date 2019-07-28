From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia: init at 0.9.0
Date: Sun, 28 Jul 2019 07:46:40 +0000
Message-ID: <65475.rc307989827@nixpkgs.nixlore.dev>
In-Reply-To: <65475.patch.b9b75d971f6d@nixpkgs.nixlore.dev>
References: <65475@nixpkgs.nixlore.dev> <65475.patch.b9b75d971f6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65475#discussion_r307989827
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4610,6 +4610,10 @@ in {
>  
>    seqdiag = callPackage ../development/python-modules/seqdiag { };
>  
> +  sequoia = callPackage ../tools/security/sequoia {

toPythonModule ( callPackage ....
