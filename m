From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/moinmoin: init module
Date: Mon, 09 Sep 2019 06:00:13 +0000
Message-ID: <68327.rc322074130@nixpkgs.nixlore.dev>
In-Reply-To: <68327.patch.ad034104cc97@nixpkgs.nixlore.dev>
References: <68327@nixpkgs.nixlore.dev> <68327.patch.ad034104cc97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68327#discussion_r322074130
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -161,6 +161,7 @@ in
>    miniflux = handleTest ./miniflux.nix {};
>    minio = handleTest ./minio.nix {};
>    misc = handleTest ./misc.nix {};
> +  moin = handleText ./moin.nix {};

Typo?
