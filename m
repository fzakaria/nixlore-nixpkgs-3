From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.djangorestframework: 3.8.2 -> 3.9.0
Date: Fri, 26 Oct 2018 17:58:43 +0000
Message-ID: <49172.c433493063@nixpkgs.nixlore.dev>
In-Reply-To: <49172@nixpkgs.nixlore.dev>
References: <49172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49172#issuecomment-433493063
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49172&attempt_id=1c4f9881-8b87-41d3-ac90-bea5bbf8e313)

Attempted: python36Packages.djangorestframework

Partial log (click to expand)
```
installing
/private/tmp/nix-build-python3.6-djangorestframework-3.9.0.drv-0/djangorestframework-3.9.0/dist /private/tmp/nix-build-python3.6-djangorestframework-3.9.0.drv-0/djangorestframework-3.9.0
Processing ./djangorestframework-3.9.0-py2.py3-none-any.whl
Installing collected packages: djangorestframework
Successfully installed djangorestframework-3.9.0
/private/tmp/nix-build-python3.6-djangorestframework-3.9.0.drv-0/djangorestframework-3.9.0
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/pk1id2qypld5sd5bhx6mbiaky1nak5n6-python3.6-djangorestframework-3.9.0/lib
patching script interpreter paths in /nix/store/pk1id2qypld5sd5bhx6mbiaky1nak5n6-python3.6-djangorestframework-3.9.0
```
