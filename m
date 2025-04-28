From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefly-pico: init at 1.13.0/init module
Date: Mon, 28 Apr 2025 19:02:59 +0000
Message-ID: <402036.rc2064340644@nixpkgs.nixlore.dev>
In-Reply-To: <402036.patch.ab0717b0325b@nixpkgs.nixlore.dev>
References: <402036@nixpkgs.nixlore.dev> <402036.patch.ab0717b0325b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402036#discussion_r2064340644
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20250428190259.vr1iTPiRm2q0DZkkdPz0TG9BiysSxMKxXJsxsKvPChA@z>

> diff --git a/pkgs/by-name/fi/firefly-pico/package.nix b/pkgs/by-name/fi/firefly-pico/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    rm -R $out/share/php/firefly-pico/{storage,bootstrap/cache}
> +    ln -s ${dataDir}/storage $out/share/php/firefly-pico/storage
> +    ln -s ${dataDir}/cache $out/share/php/firefly-pico/bootstrap/cache
> +  '';
> +
> +  meta = {
> +    changelog = "https://github.com/cioraneanu/firefly-pico/releases/tag/${finalAttrs.version}";
> +    description = "Firefly III: a personal finances manager";

```suggestion
    description = "Delightful Firefly III companion web app for effortless transaction tracking";
```
