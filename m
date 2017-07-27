From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Yade: init at 2017.01a
Date: Thu, 27 Jul 2017 10:18:17 +0000
Message-ID: <26873.rc129804705@nixpkgs.nixlore.dev>
In-Reply-To: <26873.patch.488bc5ba36bc@nixpkgs.nixlore.dev>
References: <26873@nixpkgs.nixlore.dev> <26873.patch.488bc5ba36bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26873#discussion_r129804705
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/yade/default.nix b/pkgs/applications/science/physics/yade/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +      python2Packages.wrapPython
> +    ];
> +
> +    buildInputs = [ 
> +      boost
> +      cgal
> +      loki
> +      python27Full

Do not use `python27Full`. What do you need?
