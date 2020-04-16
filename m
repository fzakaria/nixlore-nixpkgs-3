From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmrig-proxy: 5.0.1 -> 5.10.0
Date: Thu, 16 Apr 2020 02:13:16 +0000
Message-ID: <85290.rc409239707@nixpkgs.nixlore.dev>
In-Reply-To: <85290.patch.e96eec7e367a@nixpkgs.nixlore.dev>
References: <85290@nixpkgs.nixlore.dev> <85290.patch.e96eec7e367a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85290#discussion_r409239707
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xmrig/proxy.nix b/pkgs/applications/misc/xmrig/proxy.nix
> @@ -4,13 +4,13 @@
> [...]
>      owner = "xmrig";
>      repo = "xmrig-proxy";
>      rev = "v${version}";
> -    sha256 = "0lp11p4lf03l9x2kcpq1j19z7c1zrdvjmcfh2xyvlbw8pqx0hxkv";
> +    sha256 = "1p8bxp2nv30c3j3kb0bpby86378h6m7nv2vvzw06lqsj5fqbw4g5";
>    };
>  
>    nativeBuildInputs = [ cmake ];

According to https://github.com/xmrig/xmrig-proxy/releases/tag/v5.7.0 the `libuuid` dependency can be removed from `buildInputs`:

> Removed `libuuid` dependency on Linux.
