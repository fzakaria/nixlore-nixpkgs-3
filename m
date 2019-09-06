From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Drop unsupported go version 1.11
Date: Fri, 06 Sep 2019 10:18:51 +0000
Message-ID: <68195.rc321671090@nixpkgs.nixlore.dev>
In-Reply-To: <68195@nixpkgs.nixlore.dev>
References: <68195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68195#discussion_r321671090
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/skydive/default.nix b/pkgs/tools/networking/skydive/default.nix
> @@ -41,5 +41,6 @@ buildGoPackage rec {
>      license = lib.licenses.asl20;
>      platforms = [ "x86_64-linux" ];
>      maintainers = [ lib.maintainers.lewo ];

cc @nlewo
