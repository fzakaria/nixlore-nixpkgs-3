From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix derivation names
Date: Mon, 28 May 2018 03:14:25 +0000
Message-ID: <41162.c392408226@nixpkgs.nixlore.dev>
In-Reply-To: <41162@nixpkgs.nixlore.dev>
References: <41162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41162#issuecomment-392408226
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41162&attempt_id=864aa881-f0bc-4b99-9407-188cd3b33115)

Attempted: weechat

The following builds were skipped because they don't evaluate on x86_64-darwin: uzbl, coyim, salut_a_toi, gwyddion, ripser

Partial log (click to expand)
```
1 gem installed
post-installation fixup
patching script interpreter paths in /nix/store/9wbmsanv1rm4j6ki3xspshp1iazcjr0f-ruby2.4.4-asciidoctor-pdf-1.5.0.alpha.16
/nix/store/9wbmsanv1rm4j6ki3xspshp1iazcjr0f-ruby2.4.4-asciidoctor-pdf-1.5.0.alpha.16/lib/ruby/gems/2.4.0/gems/asciidoctor-pdf-1.5.0.alpha.16/bin/asciidoctor-pdf: interpreter directive changed from "/usr/bin/env ruby" to "/nix/store/9b3fj6j8qa0vl4clib1rq1qa7352sl89-ruby-2.4.4/bin/ruby"
cannot build derivation '/nix/store/dazm1qfb3j2gz8j9inzk7x184mlic636-asciidoctor-1.5.6.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/vzcvqxgkw0xbxm1k925snxd4gml2q50h-asciidoctor-1.5.6.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fnisicq6r0amyzm101vqzyrqlwkq8ppi-weechat-2.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/i0cy95jbxivbsvimmzcswa84ai3fpqfk-weechat-plugins.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/skswzh34nsrbammfcrza283501dxqb5i-weechat-2.1.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/skswzh34nsrbammfcrza283501dxqb5i-weechat-2.1.drv' failed
```
