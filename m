From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clingcon: init at 3.3.0
Date: Sun, 08 Mar 2020 13:30:05 +0000
Message-ID: <80719.rc389369568@nixpkgs.nixlore.dev>
In-Reply-To: <80719.rc382836826@nixpkgs.nixlore.dev>
References: <80719@nixpkgs.nixlore.dev> <80719.rc382836826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80719#discussion_r389369568
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/potassco/clingcon.nix b/pkgs/applications/science/logic/potassco/clingcon.nix
> @@ -0,0 +1,39 @@
> [...]
> +  cmakeFlags = [
> +    "-DCLINGCON_MANAGE_RPATH=ON"
> +    "-DCLINGO_BUILD_WITH_PYTHON=OFF"
> +    "-DCLINGO_BUILD_WITH_LUA=OFF"
> +  ];
> +
> +  meta = {
> +    inherit version;

Well, I sometimes use update-walker when I remember to update Clingo
