From: "juliendehos" <juliendehos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zimreader: update for using tntnet-2.2.1 ?
Date: Mon, 03 Oct 2016 09:54:14 +0000
Message-ID: <17815.rc81520601@nixpkgs.nixlore.dev>
In-Reply-To: <17815.rc81450401@nixpkgs.nixlore.dev>
References: <17815@nixpkgs.nixlore.dev> <17815.rc81450401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17815#discussion_r81520601
X-GitHub-Login: juliendehos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/zimreader/tntnet221.patch b/pkgs/tools/text/zimreader/tntnet221.patch
> @@ -0,0 +1,62 @@
> +--- a/src/main.cpp	2016-08-17 00:54:46.329502545 +0200

Oops. Yes, you're right: I've changed the url to a forked repo which is already patched so the the patch is not required anymore here. 
Fixed. Thanks.
