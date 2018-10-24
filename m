From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.smart_open: 1.6.0 -> 1.7.1
Date: Wed, 24 Oct 2018 04:27:02 +0000
Message-ID: <48939.c432508528@nixpkgs.nixlore.dev>
In-Reply-To: <48939@nixpkgs.nixlore.dev>
References: <48939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48939#issuecomment-432508528
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48939&attempt_id=68e1856a-a610-4bfb-a6d9-a5726393ace1)

Attempted: python36Packages.smart_open

Partial log (click to expand)
```
Requirement already satisfied: python-dateutil<3.0.0,>=2.1 in /nix/store/vmm98wzxbcw7liw5269abasbhxx34aj5-python3.6-python-dateutil-2.7.3/lib/python3.6/site-packages (from botocore<1.11.0,>=1.10.84->boto3->smart-open==1.7.1) (2.7.3)
Requirement already satisfied: six>=1.5 in /nix/store/3amg4b41sqz4vjfqyzsbrm8gmqr6skj0-python3.6-six-1.11.0/lib/python3.6/site-packages (from python-dateutil<3.0.0,>=2.1->botocore<1.11.0,>=1.10.84->boto3->smart-open==1.7.1) (1.11.0)
Installing collected packages: smart-open
Successfully installed smart-open-1.7.1
/private/tmp/nix-build-python3.6-smart_open-1.7.1.drv-0/smart_open-1.7.1
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/xgz8l58y3gp6svnpsa0ccsagrcj9n453-python3.6-smart_open-1.7.1/lib
patching script interpreter paths in /nix/store/xgz8l58y3gp6svnpsa0ccsagrcj9n453-python3.6-smart_open-1.7.1
/nix/store/xgz8l58y3gp6svnpsa0ccsagrcj9n453-python3.6-smart_open-1.7.1
```
