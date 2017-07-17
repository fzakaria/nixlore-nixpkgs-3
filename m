From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytorch: init at 0.1.12
Date: Mon, 17 Jul 2017 08:25:24 +0000
Message-ID: <27432.rc127652935@nixpkgs.nixlore.dev>
In-Reply-To: <27432.rc127649308@nixpkgs.nixlore.dev>
References: <27432@nixpkgs.nixlore.dev> <27432.rc127649308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27432#discussion_r127652935
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    bash test/run_test.sh  	    
> +  '';
> +
> +  buildInputs = [
> +     cmake
> +     gcc
> +     git
> +     openblas

Done
