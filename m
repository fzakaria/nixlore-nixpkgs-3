From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ac - init at 0.1.1
Date: Tue, 07 Nov 2017 09:23:38 +0000
Message-ID: <31342.rc149309617@nixpkgs.nixlore.dev>
In-Reply-To: <31342.patch.a2ff400f54fb@nixpkgs.nixlore.dev>
References: <31342@nixpkgs.nixlore.dev> <31342.patch.a2ff400f54fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31342#discussion_r149309617
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/ac/default.nix b/pkgs/tools/system/ac/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    mkdir -p $out/bin
> +    atscc src/ac.dats -o $out/bin/ac -O3
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/vmchale/fastcat;
> +    license = licenses.bsd3;
> +    maintainers = [];

Do you want to maintain this package?
