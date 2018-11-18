From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.plotly: 3.3.0 -> 3.4.0
Date: Sun, 18 Nov 2018 20:17:25 +0000
Message-ID: <50605.c439722275@nixpkgs.nixlore.dev>
In-Reply-To: <50605@nixpkgs.nixlore.dev>
References: <50605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50605#issuecomment-439722275
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50605&attempt_id=57982fc0-690f-4cb6-8f56-299e42795d0d)

Attempted: python27Packages.plotly, python27Packages.cufflinks, python36Packages.cufflinks

Partial log (click to expand)
```
Installing collected packages: cufflinks
Successfully installed cufflinks-0.13.0
/private/tmp/nix-build-python2.7-cufflinks-0.13.0.drv-0/cufflinks-0.13.0
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/g4dv72dqmbxqmhh5s1m7hyrvlaahkvs5-python2.7-cufflinks-0.13.0/lib
patching script interpreter paths in /nix/store/g4dv72dqmbxqmhh5s1m7hyrvlaahkvs5-python2.7-cufflinks-0.13.0
/nix/store/dsz79f95q3lld21fp6y15yd63wf0l3s8-python2.7-plotly-3.4.0
/nix/store/g4dv72dqmbxqmhh5s1m7hyrvlaahkvs5-python2.7-cufflinks-0.13.0
/nix/store/la7q7idy9d559218g7lm9mhvv2z4lhgh-python3.6-cufflinks-0.13.0
```
