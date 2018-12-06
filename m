From: "akru" <akru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkadot: init at 0.2.17
Date: Thu, 06 Dec 2018 13:21:06 +0000
Message-ID: <51569.rc239449117@nixpkgs.nixlore.dev>
In-Reply-To: <51569.rc239415172@nixpkgs.nixlore.dev>
References: <51569@nixpkgs.nixlore.dev> <51569.rc239415172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51569#discussion_r239449117
X-GitHub-Login: akru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15899,6 +15899,8 @@ in
>    parity-beta = res.altcoins.parity-beta;
>    parity-ui = res.altcoins.parity-ui;
>  
> +  polkadot = res.altcoins.polkadot;

So, let's not have expose parity/parity-beta/parity-ui too? In my opinion agreement around exports here should be the same.
