From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keystone: init at liberty version
Date: Thu, 15 Dec 2016 12:25:21 +0000
Message-ID: <20905.rc92599375@nixpkgs.nixlore.dev>
In-Reply-To: <20905.rc92586586@nixpkgs.nixlore.dev>
References: <20905@nixpkgs.nixlore.dev> <20905.rc92586586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20905#discussion_r92599375
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/keystone.nix b/nixos/tests/keystone.nix
> @@ -0,0 +1,79 @@
> +{ system ? builtins.currentSystem }:

I pushed a new commit related to your comment... but I'm really not sure it's correct.
