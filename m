From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Fri, 11 Dec 2026 11:07:07 +0000
Message-ID: <598757.rc4886807371@nixpkgs.nixlore.dev>
In-Reply-To: <598757.patch.aab96dc1a0b0@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.patch.aab96dc1a0b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4886807371
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211110707.Vm2_gqi5FWfDh-Uqq6A5huIwo01VyXZJEnotEyoxYVQ@z>

> diff --git a/pkgs/by-name/fr/frugally-deep/package.nix b/pkgs/by-name/fr/frugally-deep/package.nix
> @@ -63,7 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
>        {
>          frugally-deep = finalAttrs.finalPackage;
>        };
> -  passthru.updateScript = gitUpdater;

Sans the tailing `{ }` this didn't actually work.
