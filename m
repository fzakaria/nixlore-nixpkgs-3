From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Add Parity (Ethereum client)
Date: Wed, 28 Sep 2016 08:27:28 +0000
Message-ID: <17670.rc80865284@nixpkgs.nixlore.dev>
In-Reply-To: <17670.patch.56ca4b47e5f2@nixpkgs.nixlore.dev>
References: <17670@nixpkgs.nixlore.dev> <17670.patch.56ca4b47e5f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17670#discussion_r80865284
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/unclutter-xfixes/default.nix b/pkgs/tools/misc/unclutter-xfixes/default.nix
> @@ -7,7 +7,7 @@ let version = "1.2"; in
>  stdenv.mkDerivation {
>    name = "unclutter-xfixes-${version}";
>    version = version;
> -

Another unrelated whitespace-change. In a project the size of nix we need to be careful with those as they easily cause merge conflicts. 

(I'm all :+1: on removing trailing whitespace though!)
