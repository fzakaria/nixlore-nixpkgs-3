From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lipx: init at 1.2
Date: Fri, 19 Jul 2019 08:50:11 +0000
Message-ID: <65055.rc305260582@nixpkgs.nixlore.dev>
In-Reply-To: <65055.patch.ee9fb46eec3c@nixpkgs.nixlore.dev>
References: <65055@nixpkgs.nixlore.dev> <65055.patch.ee9fb46eec3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65055#discussion_r305260582
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lipx/default.nix b/pkgs/tools/misc/lipx/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  buildCommand = ''
> +    install -vD $src/lipx.py $out/bin/lipx
> +    chmod u+x $out/bin/lipx
> +    patchShebangs $out/bin/lipx
> +  '';
> +
> +  meta = {

License is missing, can you please find out?
