From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wireguard-go: init at 0.0.20180514
Date: Sat, 19 May 2018 09:47:08 +0000
Message-ID: <40758.rc189430332@nixpkgs.nixlore.dev>
In-Reply-To: <40758.rc189429624@nixpkgs.nixlore.dev>
References: <40758@nixpkgs.nixlore.dev> <40758.rc189429624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40758#discussion_r189430332
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wireguard-go/default.nix b/pkgs/tools/networking/wireguard-go/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +buildGoPackage rec {
> +  name = "wireguard-go-${version}";
> +  version = "0.0.20180514";
> +
> +  goPackagePath = "wireguard-go";
> +
> +  src = fetchurl {

Yes. See: https://github.com/nlopes/cgit/blob/9b7473549bf7eda7806c83e3a4a07b30dc36bcaf/ui-snapshot.c
