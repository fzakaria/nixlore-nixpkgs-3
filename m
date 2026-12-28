From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mobapp-game: init at 0.9.8
Date: Mon, 28 Dec 2026 02:16:36 +0000
Message-ID: <600533.rc5069751191@nixpkgs.nixlore.dev>
In-Reply-To: <600533.patch.02b3b11ca8f4@nixpkgs.nixlore.dev>
References: <600533@nixpkgs.nixlore.dev> <600533.patch.02b3b11ca8f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600533#discussion_r5069751191
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228021636.66r5Qf6dp3cqiwPA6PdLYALOjsEyk2_-9ESyvENvqnE@z>

> diff --git a/pkgs/by-name/mo/mobapp-game/package.nix b/pkgs/by-name/mo/mobapp-game/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  __darwinAllowLocalNetworking = true;
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    description = "A crossplatform game based on emini physics engine";

```suggestion
    description = "Crossplatform game based on emini physics engine";
```
