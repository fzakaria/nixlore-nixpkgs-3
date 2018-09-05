From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.tflearn: 0.2.1 -> 0.3.2
Date: Wed, 05 Sep 2018 15:59:43 +0000
Message-ID: <46102.rc215330646@nixpkgs.nixlore.dev>
In-Reply-To: <46102.rc215330043@nixpkgs.nixlore.dev>
References: <46102@nixpkgs.nixlore.dev> <46102.rc215330043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46102#discussion_r215330646
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -16810,19 +16810,24 @@ EOF
> [...]
> +    version = "0.3.2";
> +    name = "tflearn-${version}";
>  
> -    meta = {
> -      description = "Deep learning library featuring a higher-level API for TensorFlow";
> -      homepage    = "https://github.com/tflearn/tflearn";
> -      license     = licenses.mit;
> +    src = pkgs.fetchurl {

Example refactoring: https://github.com/NixOS/nixpkgs/pull/45763
