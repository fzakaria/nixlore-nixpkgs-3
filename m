From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: sort components when writing them out
Date: Tue, 27 Feb 2018 10:21:15 +0000
Message-ID: <35835.c368821286@nixpkgs.nixlore.dev>
In-Reply-To: <35835@nixpkgs.nixlore.dev>
References: <35835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35835#issuecomment-368821286
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35835&attempt_id=05977739-820e-4347-81b0-d24660ded454)

Partial log (click to expand)
```
checking for references to /tmp/nix-build-python3.6-requests-mock-1.3.0.drv-0 in /nix/store/hhadzkk09im45hqvks9bx0nlxdx52q1f-python3.6-requests-mock-1.3.0...
running install tests
running test
running=/nix/store/p1bp0kpmxi7nzrla7n7c4waqic0a2myk-python3-3.6.4/bin/python3.6m -m subunit.run discover requests_mock --list 
running=/nix/store/p1bp0kpmxi7nzrla7n7c4waqic0a2myk-python3-3.6.4/bin/python3.6m -m subunit.run discover requests_mock  --load-list /tmp/nix-build-python3.6-requests-mock-1.3.0.drv-0/tmpne1mpbrz
running=/nix/store/p1bp0kpmxi7nzrla7n7c4waqic0a2myk-python3-3.6.4/bin/python3.6m -m subunit.run discover requests_mock  --load-list /tmp/nix-build-python3.6-requests-mock-1.3.0.drv-0/tmp3pb4c6hp
Ran 114 tests in 0.276s
PASSED (id=0)
cannot build derivation ‘/nix/store/anh04rfpb4brp9hc2bn5gkxln64m3csj-homeassistant-0.63.3.drv’: 3 dependencies couldn't be built
error: build of ‘/nix/store/anh04rfpb4brp9hc2bn5gkxln64m3csj-homeassistant-0.63.3.drv’ failed
```
