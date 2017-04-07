From: "emanueleperuffo" <emanueleperuffo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] robomongo: 0.8.4 -> 0.9.0
Date: Fri, 07 Apr 2017 17:02:27 +0000
Message-ID: <24705.rc110435901@nixpkgs.nixlore.dev>
In-Reply-To: <24705.rc110387791@nixpkgs.nixlore.dev>
References: <24705@nixpkgs.nixlore.dev> <24705.rc110387791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24705#discussion_r110435901
X-GitHub-Login: emanueleperuffo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/robomongo/default.nix b/pkgs/applications/misc/robomongo/default.nix
> @@ -1,29 +1,50 @@
> [...]
>  stdenv.mkDerivation {
> -  name = "robomongo-0.8.4";
> +  name = "robomongo-0.9.0";
>  
>    src = fetchurl {
> -    url = https://github.com/paralect/robomongo/archive/v0.8.4.tar.gz;
> -    sha256 = "199fb08701wrw3ky7gcqyvb3z4027qjcqdnzrx5y7yi3rb4gvkzc";
> +    url = "https://download.robomongo.org/0.9.0/linux/robomongo-0.9.0-linux-x86_64-0786489.tar.gz";

I've not tried to build version 0.9.0 from source since they provide a binary with all the necessary libraries in a tar.gz.
