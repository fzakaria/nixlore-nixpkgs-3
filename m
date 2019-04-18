From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ejabberd: refactor module, add test
Date: Thu, 18 Apr 2019 19:59:46 +0000
Message-ID: <59731.rc276812347@nixpkgs.nixlore.dev>
In-Reply-To: <59731.patch.2b84c8d5604c@nixpkgs.nixlore.dev>
References: <59731@nixpkgs.nixlore.dev> <59731.patch.2b84c8d5604c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59731#discussion_r276812347
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ejabberd.nix b/nixos/tests/ejabberd.nix
> @@ -0,0 +1,259 @@
> +import ./make-test.nix {

Would you please list yourself as the maintainer of this test?
