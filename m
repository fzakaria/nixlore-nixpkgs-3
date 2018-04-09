From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] asciidoctor: 1.5.6.1 -> 1.5.6.2, also add mathematical and coderay
Date: Mon, 09 Apr 2018 13:55:17 +0000
Message-ID: <38640.c379760516@nixpkgs.nixlore.dev>
In-Reply-To: <38640@nixpkgs.nixlore.dev>
References: <38640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38640#issuecomment-379760516
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38640&attempt_id=19b5066f-f66c-4d51-a461-e3394de7ce44)

Attempted: asciidoctor

Partial log (click to expand)
```
/nix/store/3swahscf0r58635i8lq1hf8qx4w3y6hs-ruby2.4.3-mathematical-1.6.11/lib/ruby/gems/2.4.0/gems/mathematical-1.6.11/ext/mathematical/mtex2MML/script/cibuild: interpreter directive changed from "/bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/3swahscf0r58635i8lq1hf8qx4w3y6hs-ruby2.4.3-mathematical-1.6.11/lib/ruby/gems/2.4.0/gems/mathematical-1.6.11/ext/mathematical/mtex2MML/script/bootstrap: interpreter directive changed from "/bin/bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/3swahscf0r58635i8lq1hf8qx4w3y6hs-ruby2.4.3-mathematical-1.6.11/lib/ruby/gems/2.4.0/gems/mathematical-1.6.11/ext/mathematical/mtex2MML/script/tag: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/5imx3hwwa78h4qfp9daiclpqp9lb2254-ruby-2.4.3/bin/ruby"
/nix/store/gv82dganjyq4mv42pxf0571g9b5azz31-stdenv-darwin/setup: line 108: patchelf: command not found
/nix/store/gv82dganjyq4mv42pxf0571g9b5azz31-stdenv-darwin/setup: line 108: patchelf: command not found
builder for '/nix/store/92d99lpg0gz7wsdx399vqvcqggv3csnf-ruby2.4.3-mathematical-1.6.11.drv' failed with exit code 127
cannot build derivation '/nix/store/2jphfb33m1s97xqjqvlcbi1k4fz5znzh-ruby2.4.3-asciidoctor-mathematical-0.2.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3q96zmc7nyz24wxby5ahbvd3gq1pqjsd-asciidoctor-1.5.6.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/p6h20ya9dv0mkbzq4yrymmdjdjvrzpq7-asciidoctor-1.5.6.2.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/p6h20ya9dv0mkbzq4yrymmdjdjvrzpq7-asciidoctor-1.5.6.2.drv' failed
```
