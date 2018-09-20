From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcalcli: 3.4.0 -> 4.0.0a4
Date: Thu, 20 Sep 2018 22:13:58 +0000
Message-ID: <47068.c423351382@nixpkgs.nixlore.dev>
In-Reply-To: <47068@nixpkgs.nixlore.dev>
References: <47068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47068#issuecomment-423351382
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47068&attempt_id=75dce36d-a6b3-4e40-b3ab-cbc2a2fdbb6f)

Attempted: gcalcli

Partial log (click to expand)
```
Requirement already satisfied: simplejson>=2.5.0 in /nix/store/l4mi9ps6hwnj7i400k6fdmdc2dv59kvb-python2.7-simplejson-3.16.0/lib/python2.7/site-packages (from uritemplate<1,>=0.6->google-api-python-client>=1.4->gcalcli==4.0.0a4) (3.16.0)
Installing collected packages: gcalcli
Successfully installed gcalcli-4.0.0a4
/private/tmp/nix-build-gcalcli-4.0.0a4.drv-0/source
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/a3k850lkdcx7cjj51q450r0qd1zgwyhk-gcalcli-4.0.0a4/lib  /nix/store/a3k850lkdcx7cjj51q450r0qd1zgwyhk-gcalcli-4.0.0a4/bin
patching script interpreter paths in /nix/store/a3k850lkdcx7cjj51q450r0qd1zgwyhk-gcalcli-4.0.0a4
wrapping `/nix/store/a3k850lkdcx7cjj51q450r0qd1zgwyhk-gcalcli-4.0.0a4/bin/gcalcli'...
/nix/store/a3k850lkdcx7cjj51q450r0qd1zgwyhk-gcalcli-4.0.0a4
```
