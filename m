From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.plotly: 3.1.1 -> 3.3.0
Date: Wed, 24 Oct 2018 12:25:15 +0000
Message-ID: <49000.c432633918@nixpkgs.nixlore.dev>
In-Reply-To: <49000@nixpkgs.nixlore.dev>
References: <49000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49000#issuecomment-432633918
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49000&attempt_id=b5b26ab6-7da6-4f56-8896-0fcff6832a3b)

Attempted: python36Packages.plotly

Partial log (click to expand)
```
Requirement already satisfied: jsonschema!=2.5.0,>=2.4 in /nix/store/g6xqhicfarlzj4y4bycq2bfh6zh1vwrj-python3.6-jsonschema-2.6.0/lib/python3.6/site-packages (from nbformat>=4.2->plotly==3.3.0) (2.6.0)
Requirement already satisfied: ipython-genutils in /nix/store/viyqm48vqf0al6z06d6krz4ynz1lsh4q-python3.6-ipython_genutils-0.2.0/lib/python3.6/site-packages (from nbformat>=4.2->plotly==3.3.0) (0.2.0)
Installing collected packages: plotly
Successfully installed plotly-3.3.0
/private/tmp/nix-build-python3.6-plotly-3.3.0.drv-0/plotly-3.3.0
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hza54p0gq3m02j68jpvdrfjxjmmahz2v-python3.6-plotly-3.3.0/lib
patching script interpreter paths in /nix/store/hza54p0gq3m02j68jpvdrfjxjmmahz2v-python3.6-plotly-3.3.0
/nix/store/hza54p0gq3m02j68jpvdrfjxjmmahz2v-python3.6-plotly-3.3.0
```
