From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lbrynet: init at 0.9.1
Date: Tue, 21 Mar 2017 19:58:04 +0000
Message-ID: <24110.rc107259342@nixpkgs.nixlore.dev>
In-Reply-To: <24110.patch.56bff818f684@nixpkgs.nixlore.dev>
References: <24110@nixpkgs.nixlore.dev> <24110.patch.56bff818f684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24110#discussion_r107259342
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -230,6 +239,16 @@ in {
>      };
>    };
>  
> +  envparse = buildPythonPackage rec {
> +    name = "envparse-0.2.0";
> +    src = pkgs.fetchurl {

Does `fetchPypi` works here?
