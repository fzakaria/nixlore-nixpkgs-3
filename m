From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Thu, 22 Nov 2018 15:13:01 +0000
Message-ID: <50835.c441058876@nixpkgs.nixlore.dev>
In-Reply-To: <50835@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#issuecomment-441058876
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50835&attempt_id=7702695f-d7c0-4fe5-9686-c1b53232f377)

Attempted: go_1_11

Partial log (click to expand)
```
cannot link '/nix/store/.links/03y15ya0mjkqk3c9qpv4cw2h0dyqp5z6h5i5a6km4llbrk6kxva6' to '/nix/store/7l2barcnbj9g7b5109i7c48k32cal8m3-go-1.11.2/share/go/pkg/obj/go-build/18/18adc2f911db5cb9cdd8e095c18a64e414a3cc6572e834086a5a78dd0e9ca919-a': No space left on device
cannot link '/nix/store/.links/1qiw99r6846zcz7n92v90ihwd1fw54c325cmxip35899d2bvhiqp' to '/nix/store/7l2barcnbj9g7b5109i7c48k32cal8m3-go-1.11.2/share/go/pkg/obj/go-build/ff/ff540062b0cbec72f2d8d03011dcb4bbbd88b0d88574cd8c244e1c7f086542c6-d': No space left on device
cannot link '/nix/store/.links/17a43gx5dyh7sq48lgacf0yk8a184xdka5xk5hh7bmkk178zgc3i' to '/nix/store/7l2barcnbj9g7b5109i7c48k32cal8m3-go-1.11.2/share/go/pkg/obj/go-build/8a/8a4d670d42ed2f1eed43c2459e9fb6057b390c3ec654a58a46b20f3b1f9b5c10-a': No space left on device
cannot link '/nix/store/.links/17rkdxpj1y53aijjdjyv2gf1vlcj3lgy94sla4ipw4ijwrd4nxh9' to '/nix/store/7l2barcnbj9g7b5109i7c48k32cal8m3-go-1.11.2/share/go/pkg/obj/go-build/4c/4c8eb3daf231be4945646ec336a0c3610a161e8df3548673ef98e49af43d1983-d': No space left on device
cannot link '/nix/store/.links/1fcqplxypsz9lz0im3mha5sw4pxcz7vli23qwsmfr8qkwk68py08' to '/nix/store/7l2barcnbj9g7b5109i7c48k32cal8m3-go-1.11.2/share/go/pkg/obj/go-build/0e/0e6aa74d97ca5d7d5017a35c47582168ca908af8851ceb0e14671dc99ff7a90a-a': No space left on device
cannot link '/nix/store/.links/1v111sz0nhx1nj6v8h29yy8vmw8lv7glz0y1prsjbr66czm4877f' to '/nix/store/7l2barcnbj9g7b5109i7c48k32cal8m3-go-1.11.2/share/go/pkg/obj/go-build/7d/7d839ae13b0c882dcf9723a3a90ef41354d190b824d2c295eeccdf31ab820494-a': No space left on device
cannot link '/nix/store/.links/1vwkak19lxddz9vkx6prpiwmcs72kccb01j3ccps8xcgm44f3hh7' to '/nix/store/7l2barcnbj9g7b5109i7c48k32cal8m3-go-1.11.2/share/go/pkg/obj/go-build/93/933177152cf6735d70fff5f37d65357eb807d7dfb162f365b2c28546301cc01a-a': No space left on device
cannot link '/nix/store/.links/16k1398v4fwiqhrfha32p0dp8925bsjdhdfijlwsrkn4nvzbqf6d' to '/nix/store/7l2barcnbj9g7b5109i7c48k32cal8m3-go-1.11.2/share/go/pkg/obj/go-build/1b/1b360a335c6b1f881f1bd2e260e0822a7fdd7a58c957f2d04ca941bcb418f748-a': No space left on device
cannot link '/nix/store/.links/0wig004ba89v75ryw9z8xrr1z68zbf4zwz5wgvf4g223la1jp4jx' to '/nix/store/7l2barcnbj9g7b5109i7c48k32cal8m3-go-1.11.2/share/go/pkg/obj/go-build/07/0751a219c6f768fa93411c7093084ddf4308a709b05e0fef2ec363fcab21b585-a': No space left on device
/nix/store/7l2barcnbj9g7b5109i7c48k32cal8m3-go-1.11.2
```
