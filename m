From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update to docker 1.13.x
Date: Wed, 07 Dec 2016 10:30:33 +0000
Message-ID: <20656.rc91265164@nixpkgs.nixlore.dev>
In-Reply-To: <20656.rc91108620@nixpkgs.nixlore.dev>
References: <20656@nixpkgs.nixlore.dev> <20656.rc91108620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20656#discussion_r91265164
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/proxy.nix b/pkgs/applications/virtualization/docker/proxy.nix
> @@ -0,0 +1,36 @@
> [...]
> +  
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp docker-proxy $out/bin
> +  '';
> +
> +  meta = {
> +    description = "Docker garbage collection of containers and images";

Oh wow, I guess I was a little bit tired 😂
