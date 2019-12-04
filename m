From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test: Use retry() in all looping functions that need timeouts
Date: Wed, 04 Dec 2019 00:02:31 +0000
Message-ID: <74898.rc353487202@nixpkgs.nixlore.dev>
In-Reply-To: <74898.patch.a16695578b3f@nixpkgs.nixlore.dev>
References: <74898@nixpkgs.nixlore.dev> <74898.patch.a16695578b3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74898#discussion_r353487202
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/pam-oath-login.nix b/nixos/tests/pam-oath-login.nix
> @@ -1,4 +1,4 @@
> -import ./make-test.nix ({ ... }:

This should go in a separate PR.
