From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] space-grotesk: init at 2.0.0
Date: Sat, 26 Dec 2026 10:35:44 +0000
Message-ID: <382019.rc5060074809@nixpkgs.nixlore.dev>
In-Reply-To: <382019.rc2264985705@nixpkgs.nixlore.dev>
References: <382019@nixpkgs.nixlore.dev> <382019.rc2264985705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382019#discussion_r5060074809
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/space-grotesk/package.nix b/pkgs/by-name/sp/space-grotesk/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    install -Dm644 SpaceGrotesk-${version}/ttf/static/*.ttf $out/share/fonts/truetype/
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "https://floriankarsten.github.io/space-grotesk";
> +    description = "A proportional sans-serif typeface retaining monospace's idiosyncratic details while optimizing for improved readability";

@lavafroth Probably unnecessary to me.
