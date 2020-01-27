From: "GRBurst" <GRBurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-fan: init at 0.0.6
Date: Mon, 27 Jan 2020 12:57:08 +0000
Message-ID: <78474.rc371224790@nixpkgs.nixlore.dev>
In-Reply-To: <78474.rc371020534@nixpkgs.nixlore.dev>
References: <78474@nixpkgs.nixlore.dev> <78474.rc371020534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78474#discussion_r371224790
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -147,6 +147,8 @@ in {
>  
>    alerta-server = callPackage ../development/python-modules/alerta-server { };
>  
> +  amdgpu-fan = callPackage ../tools/video/amdgpu-fan { };

thanks for the feedback @jonringer , did not know about the `toPythonApplication`, awesome.
