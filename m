From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rayforge: 1.11.2 -> 1.14.0
Date: Sat, 14 Nov 2026 02:55:41 +0000
Message-ID: <587263.rc4571082079@nixpkgs.nixlore.dev>
In-Reply-To: <587263.patch.e3db651e9c6e@nixpkgs.nixlore.dev>
References: <587263@nixpkgs.nixlore.dev> <587263.patch.e3db651e9c6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587263#discussion_r4571082079
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261114025541.Q5MHuv2xxPWryotZNRF-sUMuoTvf9TcsxumHGC4hbY8@z>

> diff --git a/pkgs/development/python-modules/raydriver/default.nix b/pkgs/development/python-modules/raydriver/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    pytest-asyncio
> +    pytest-timeout
> +    pytestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [ "raydriver" ];
> +
> +  meta = {

```suggestion
  meta = {
    changelog = "https://github.com/barebaric/raydriver/releases/tag/${finalAttrs.src.tag}";
```
