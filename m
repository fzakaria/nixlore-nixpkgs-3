From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phoronix-test-suite: add tests
Date: Sat, 07 Dec 2019 15:35:18 +0000
Message-ID: <75117.rc355127856@nixpkgs.nixlore.dev>
In-Reply-To: <75117.rc355068735@nixpkgs.nixlore.dev>
References: <75117@nixpkgs.nixlore.dev> <75117.rc355068735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75117#discussion_r355127856
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/phoronix-test-suite/tests.nix b/pkgs/tools/misc/phoronix-test-suite/tests.nix
> @@ -0,0 +1,18 @@
> +{ stdenv, phoronix-test-suite }:
> +
> +with phoronix-test-suite;

ok, i understand. the inherit is good, will use it.

reminds me of pythons `from phoronix-test-suite import pname version`
