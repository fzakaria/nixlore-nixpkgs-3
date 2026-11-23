From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovsx: init at 1.5.0
Date: Mon, 23 Nov 2026 08:56:44 +0000
Message-ID: <573130.rc4663611264@nixpkgs.nixlore.dev>
In-Reply-To: <573130.rc4644806741@nixpkgs.nixlore.dev>
References: <573130@nixpkgs.nixlore.dev> <573130.rc4644806741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573130#discussion_r4663611264
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261123085644.bfC-34GQLqj-xmgEpHCIuuvAdSsZWBQ9d9vu-zhXqlU@z>

> diff --git a/pkgs/by-name/ov/ovsx/package.nix b/pkgs/by-name/ov/ovsx/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/lib/ovsx
> +    cp -r bin $out/lib/ovsx
> +    cp -r lib $out/lib/ovsx
> +    cp -r package.json $out/lib/ovsx
> +    cp -r node_modules $out/lib/ovsx

Good idea, done.
