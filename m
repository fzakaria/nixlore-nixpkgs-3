From: "mael-queau" <mael-queau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pumpkin: Fix misconfigured source version
Date: Tue, 22 Dec 2026 15:58:45 +0000
Message-ID: <604293.rc5019982247@nixpkgs.nixlore.dev>
In-Reply-To: <604293.rc5014181972@nixpkgs.nixlore.dev>
References: <604293@nixpkgs.nixlore.dev> <604293.rc5014181972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604293#discussion_r5019982247
X-GitHub-Login: mael-queau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222155845.zLl2BwW-kQk4oqvk-dK0TVWca2I7Zj5_u-zR5zM0l3Q@z>

> diff --git a/nixos/tests/pumpkin.nix b/nixos/tests/pumpkin.nix
> @@ -42,5 +42,6 @@ in
>    meta.maintainers = with lib.maintainers; [
>      DerGrumpf
>      jk
> +    mael-queau

Same thing as for the module, I was intending to help maintain those tests as well in future. Contrary to the module, I hadn't started working on anything specific, but I figured they went hand-in-hand since I most likely would have had to adapt those tests and create new ones as I maintained the module. As I mentioned in my other comment, if you find it more appropriate for me to only add myself once I eventually open that PR, or if you believe I should have mentioned my reasoning earlier, I understand
