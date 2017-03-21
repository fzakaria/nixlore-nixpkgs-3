From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lbrynet: init at 0.9.1
Date: Tue, 21 Mar 2017 19:58:29 +0000
Message-ID: <24110.rc107259411@nixpkgs.nixlore.dev>
In-Reply-To: <24110.patch.56bff818f684@nixpkgs.nixlore.dev>
References: <24110@nixpkgs.nixlore.dev> <24110.patch.56bff818f684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24110#discussion_r107259411
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7993,6 +8059,15 @@ in {
>      };
>    };
>  
> +  jsonrpc = buildPythonPackage rec {
> +    name = "jsonrpc-1.2";
> +
> +    src = pkgs.fetchurl {

see above
