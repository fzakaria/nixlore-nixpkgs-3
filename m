From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 2.5.1 -> 2.6.6
Date: Fri, 18 Dec 2026 15:31:49 +0000
Message-ID: <603606.rc4979497721@nixpkgs.nixlore.dev>
In-Reply-To: <603606.patch.b25789cb4280@nixpkgs.nixlore.dev>
References: <603606@nixpkgs.nixlore.dev> <603606.patch.b25789cb4280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603606#discussion_r4979497721
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218153149.7AQAWDC9b2gz4Mn9cCkiHrypdZg5IGOZSN3-Q5l0En4@z>

> diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
> @@ -1,227 +1,360 @@
> [...]
> -  writableTmpDirAsHomeHook,
> +  vulkan-loader,
> +  wayland,
> +  xcbuild,
> +  zig_0_17,
>    zstd,
> -
> -  commandLineArgs ? "",

i would leave that or write a release message that this option was removed.
