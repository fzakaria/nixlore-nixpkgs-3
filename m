From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sslh: make it possible (and the default) to listen on ipv6, plus regression test
Date: Wed, 24 Jun 2020 10:40:39 +0000
Message-ID: <77982.rc444804309@nixpkgs.nixlore.dev>
In-Reply-To: <77982.rc368228003@nixpkgs.nixlore.dev>
References: <77982@nixpkgs.nixlore.dev> <77982.rc368228003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77982#discussion_r444804309
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sslh.nix b/nixos/modules/services/networking/sslh.nix
> @@ -56,9 +60,9 @@ in
>        };
>  
>        listenAddress = mkOption {

Hmm I forgot to mark this conversation as solved. I had already renamed the option with mkRenamedOptionModule so it's user friendly.
