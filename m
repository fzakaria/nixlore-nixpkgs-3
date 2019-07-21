From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/xserver: add option to install custom xkb layouts
Date: Sun, 21 Jul 2019 22:51:21 +0000
Message-ID: <47764.rc305639698@nixpkgs.nixlore.dev>
In-Reply-To: <47764.rc305620433@nixpkgs.nixlore.dev>
References: <47764@nixpkgs.nixlore.dev> <47764.rc305620433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47764#discussion_r305639698
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-cli-core/default.nix b/pkgs/development/python-modules/azure-cli-core/default.nix
> @@ -33,11 +33,11 @@
> [...]
>    pname = "azure-cli-core";
> -  version = "2.0.66";
> +  version = "2.0.69";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "0fp6b2x1l9bg07pca7asm80rnjlc4kkm061s3nrb55yj6awsnim5";
> +    sha256 = "797c4fab2285aa2ac316daf692c1e8f6b14186c059805e8a57332b4d83d7bb23";

This sometimes happens when I do an interactive rebase and go a commit too far. I don't know how to make github not pick these up, besides rebasing again.
