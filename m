From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.plotly: 3.3.0 -> 3.4.0
Date: Sun, 18 Nov 2018 16:23:58 +0000
Message-ID: <50605.c439705181@nixpkgs.nixlore.dev>
In-Reply-To: <50605@nixpkgs.nixlore.dev>
References: <50605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50605#issuecomment-439705181
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50605&attempt_id=f224129f-4d57-4b68-9d45-873a146976a9)

Attempted: python36Packages.plotly

Partial log (click to expand)
```
Requirement already satisfied: jsonschema!=2.5.0,>=2.4 in /nix/store/g6xqhicfarlzj4y4bycq2bfh6zh1vwrj-python3.6-jsonschema-2.6.0/lib/python3.6/site-packages (from nbformat>=4.2->plotly==3.4.0) (2.6.0)
Requirement already satisfied: ipython-genutils in /nix/store/viyqm48vqf0al6z06d6krz4ynz1lsh4q-python3.6-ipython_genutils-0.2.0/lib/python3.6/site-packages (from nbformat>=4.2->plotly==3.4.0) (0.2.0)
Installing collected packages: plotly
Successfully installed plotly-3.4.0
/private/tmp/nix-build-python3.6-plotly-3.4.0.drv-0/plotly-3.4.0
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jmmb207bs3p85bq1ajayc318in3b8kv9-python3.6-plotly-3.4.0/lib
patching script interpreter paths in /nix/store/jmmb207bs3p85bq1ajayc318in3b8kv9-python3.6-plotly-3.4.0
/nix/store/jmmb207bs3p85bq1ajayc318in3b8kv9-python3.6-plotly-3.4.0
```
