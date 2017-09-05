From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add basic kernel tests
Date: Tue, 05 Sep 2017 14:17:19 +0000
Message-ID: <28988.rc137000309@nixpkgs.nixlore.dev>
In-Reply-To: <28988.patch.656ec9de0e7f@nixpkgs.nixlore.dev>
References: <28988@nixpkgs.nixlore.dev> <28988.patch.656ec9de0e7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28988#discussion_r137000309
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kernel-lts.nix b/nixos/tests/kernel-lts.nix
> @@ -0,0 +1,17 @@
> +import ./make-test.nix ({ pkgs, ...} : {
> +  name = "kernel-latest";

`kernel-lts`?
