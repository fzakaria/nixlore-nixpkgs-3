From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] home-assistant: add multiple dependencies
Date: Thu, 01 Mar 2018 03:39:25 +0000
Message-ID: <36108.c369464446@nixpkgs.nixlore.dev>
In-Reply-To: <36108@nixpkgs.nixlore.dev>
References: <36108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36108#issuecomment-369464446
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36108&attempt_id=b41f914a-005e-4179-b142-01550b20b75f)

Partial log (click to expand)
```
checking for references to /tmp/nix-build-python3.6-requests-mock-1.3.0.drv-0 in /nix/store/hhadzkk09im45hqvks9bx0nlxdx52q1f-python3.6-requests-mock-1.3.0...
running install tests
running test
running=/nix/store/p1bp0kpmxi7nzrla7n7c4waqic0a2myk-python3-3.6.4/bin/python3.6m -m subunit.run discover requests_mock --list 
running=/nix/store/p1bp0kpmxi7nzrla7n7c4waqic0a2myk-python3-3.6.4/bin/python3.6m -m subunit.run discover requests_mock  --load-list /tmp/nix-build-python3.6-requests-mock-1.3.0.drv-0/tmp5seucc26
running=/nix/store/p1bp0kpmxi7nzrla7n7c4waqic0a2myk-python3-3.6.4/bin/python3.6m -m subunit.run discover requests_mock  --load-list /tmp/nix-build-python3.6-requests-mock-1.3.0.drv-0/tmpjrdxdkcm
Ran 114 tests in 0.298s
PASSED (id=0)
cannot build derivation ‘/nix/store/anh04rfpb4brp9hc2bn5gkxln64m3csj-homeassistant-0.63.3.drv’: 3 dependencies couldn't be built
error: build of ‘/nix/store/anh04rfpb4brp9hc2bn5gkxln64m3csj-homeassistant-0.63.3.drv’ failed
```
