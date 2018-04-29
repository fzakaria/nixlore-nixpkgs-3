From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli: 1.14.50 -> 1.15.10; fix build
Date: Sun, 29 Apr 2018 16:48:46 +0000
Message-ID: <39678.c385264710@nixpkgs.nixlore.dev>
In-Reply-To: <39678@nixpkgs.nixlore.dev>
References: <39678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39678#issuecomment-385264710
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39678&attempt_id=7fa3a4bf-7406-4041-a406-f1679b4d9563)

Attempted: awscli

Partial log (click to expand)
```
Requirement already satisfied: six>=1.5 in /nix/store/vdf3cj4k3v84h8m1h4r6lxminl1h4icz-python2.7-six-1.11.0/lib/python2.7/site-packages (from python-dateutil<3.0.0,>=2.1; python_version >= "2.7"->botocore<=1.11,>=1.10.9->awscli==1.15.10)
Installing collected packages: awscli
Successfully installed awscli-1.15.10
/private/tmp/nix-build-awscli-1.15.10.drv-0/awscli-1.15.10
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/i5yclaq1m1a1z9dxg7b4aqj20c09qrff-awscli-1.15.10/lib  /nix/store/i5yclaq1m1a1z9dxg7b4aqj20c09qrff-awscli-1.15.10/bin
patching script interpreter paths in /nix/store/i5yclaq1m1a1z9dxg7b4aqj20c09qrff-awscli-1.15.10
wrapping `/nix/store/i5yclaq1m1a1z9dxg7b4aqj20c09qrff-awscli-1.15.10/bin/aws'...
wrapping `/nix/store/i5yclaq1m1a1z9dxg7b4aqj20c09qrff-awscli-1.15.10/bin/aws_completer'...
```
