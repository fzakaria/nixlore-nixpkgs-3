From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zola: 0.9.0 -> 0.10.0
Date: Wed, 19 Feb 2020 02:45:32 +0000
Message-ID: <80411.rc381050084@nixpkgs.nixlore.dev>
In-Reply-To: <80411.patch.7b04af1b89e0@nixpkgs.nixlore.dev>
References: <80411@nixpkgs.nixlore.dev> <80411.patch.7b04af1b89e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80411#discussion_r381050084
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/zola/default.nix b/pkgs/applications/misc/zola/default.nix
> @@ -1,23 +1,19 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "getzola";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "13kbgxh7r6124d1fjdf0x599j1kpgixp1y9d299zb5vrd6rf5wy5";
> +    sha256 = "112aqv21gy1fbly5v2x3ph32pr82d1mwh0q57yfaaqygz2madypb";
>    };
> -  cargoPatches = [ ./cargo-lock.patch ];

please also remove `cargo-lock.patch`
