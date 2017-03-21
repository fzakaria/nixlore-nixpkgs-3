From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lbrynet: init at 0.9.1
Date: Tue, 21 Mar 2017 19:58:48 +0000
Message-ID: <24110.rc107259489@nixpkgs.nixlore.dev>
In-Reply-To: <24110.patch.56bff818f684@nixpkgs.nixlore.dev>
References: <24110@nixpkgs.nixlore.dev> <24110.patch.56bff818f684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24110#discussion_r107259489
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9937,6 +10021,24 @@ in {
>      };
>    };
>  
> +  seccure = buildPythonPackage rec {
> +    name = "seccure-0.3.2";
> +
> +    src = pkgs.fetchurl {

see above.
