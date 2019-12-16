From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.networking: Port tests to python
Date: Mon, 16 Dec 2019 20:33:17 +0000
Message-ID: <75721.rc358449594@nixpkgs.nixlore.dev>
In-Reply-To: <75721.rc358080451@nixpkgs.nixlore.dev>
References: <75721@nixpkgs.nixlore.dev> <75721.rc358080451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75721#discussion_r358449594
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
> @@ -435,15 +435,15 @@ let
>        nodes.client2 = node "192.168.1.2";
>        testScript = { ... }:
>          ''
> -          startAll;
> +          start_all()
>  
>            # Wait for networking to be configured

Thanks, updated the PR
