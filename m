From: "ProxyVT" <ProxyVT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qmplay2: 26.06.27 -> 26.08.02
Date: Sun, 02 Aug 2026 19:20:44 +0000
Message-ID: <548515.rc3700088284@nixpkgs.nixlore.dev>
In-Reply-To: <548515.patch.9ffe85d8a7b4@nixpkgs.nixlore.dev>
References: <548515@nixpkgs.nixlore.dev> <548515.patch.9ffe85d8a7b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548515#discussion_r3700088284
X-GitHub-Login: ProxyVT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260802192044.zJalemB3CPAW2RUpE4VWewp0wC0GHB9gd8YHewG_kQM@z>

> diff --git a/pkgs/by-name/qm/qmplay2/sources.nix b/pkgs/by-name/qm/qmplay2/sources.nix
> @@ -21,13 +21,13 @@
>      let
>        self = {
>          pname = "vulkan-headers";
> -        version = "1.4.350";
> +        version = "1.4.358";

This version of QMPlay2 still uses vulkan-headers 1.4.350 ([8864cdc896bbc2a9b6eb36b3218fc9ef57908d77](https://github.com/zaps166/QMPlay2/tree/master/src/qmplay2/vulkan)), so I'd suggest holding off on updating it for now.
