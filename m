From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quantomatic: init at 0.7
Date: Mon, 26 Nov 2018 22:53:13 +0000
Message-ID: <51064.c441831588@nixpkgs.nixlore.dev>
In-Reply-To: <51064@nixpkgs.nixlore.dev>
References: <51064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51064#issuecomment-441831588
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51064&attempt_id=0e56a666-1a34-40c9-abcf-f1bb486f35d5)

Attempted: quantomatic

Partial log (click to expand)
```
  inflating: ZuluJCEPolicies/US_export_policy.jar
post-installation fixup
moving /nix/store/8a5qqrdbc01bacraaka3nzk8dia3zp1n-zulu1.8.0_121-8.20.0.5/man to /nix/store/8a5qqrdbc01bacraaka3nzk8dia3zp1n-zulu1.8.0_121-8.20.0.5/share/man
gzipping man pages under /nix/store/8a5qqrdbc01bacraaka3nzk8dia3zp1n-zulu1.8.0_121-8.20.0.5/share/man/
strip is /nix/store/mvpvjar6m4jpjcz48715w2pax53djv6g-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8a5qqrdbc01bacraaka3nzk8dia3zp1n-zulu1.8.0_121-8.20.0.5/lib  /nix/store/8a5qqrdbc01bacraaka3nzk8dia3zp1n-zulu1.8.0_121-8.20.0.5/bin
patching script interpreter paths in /nix/store/8a5qqrdbc01bacraaka3nzk8dia3zp1n-zulu1.8.0_121-8.20.0.5
building '/nix/store/dxqfn1ygcnw1b762y1y7x9j7jsq54mdj-quantomatic-0.7.drv'...
installing
/nix/store/vfa156b335hqc0g8bpwlp5pi62mlfj29-quantomatic-0.7
```
