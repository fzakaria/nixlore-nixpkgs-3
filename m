From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Fri, 18 Dec 2026 19:15:11 +0000
Message-ID: <598757.rc4982161138@nixpkgs.nixlore.dev>
In-Reply-To: <598757.rc4886807371@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.rc4886807371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4982161138
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/frugally-deep/package.nix b/pkgs/by-name/fr/frugally-deep/package.nix
> @@ -63,7 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
>        {
>          frugally-deep = finalAttrs.finalPackage;
>        };
> -  passthru.updateScript = gitUpdater;

Oh I didn't see that it was removed code, I'm dumb sorry
