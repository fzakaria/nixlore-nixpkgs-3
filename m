From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.dropbox: 9.0.0 -> 9.1.0
Date: Fri, 09 Nov 2018 08:12:22 +0000
Message-ID: <49996.c437282780@nixpkgs.nixlore.dev>
In-Reply-To: <49996@nixpkgs.nixlore.dev>
References: <49996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49996#issuecomment-437282780
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49996&attempt_id=00edf7c5-36f6-468b-a983-bc4e6923ca81)

Attempted: python36Packages.dropbox

Partial log (click to expand)
```
Requirement already satisfied: certifi>=2017.4.17 in /nix/store/9j3gfa7by9id4s06hn66s3vrw0jih1yj-python3.6-certifi-2018.8.24/lib/python3.6/site-packages (from requests>=2.16.2->dropbox==9.1.0) (2018.8.24)
Requirement already satisfied: urllib3<1.24,>=1.21.1 in /nix/store/3i735znivwmy0lbrv6rb6wdrchavi4ss-python3.6-urllib3-1.23/lib/python3.6/site-packages (from requests>=2.16.2->dropbox==9.1.0) (1.23)
Installing collected packages: dropbox
Successfully installed dropbox-9.1.0
/private/tmp/nix-build-python3.6-dropbox-9.1.0.drv-0/dropbox-9.1.0
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ifllfbjzx4scikk0ijmnd1g17jl7avsp-python3.6-dropbox-9.1.0/lib
patching script interpreter paths in /nix/store/ifllfbjzx4scikk0ijmnd1g17jl7avsp-python3.6-dropbox-9.1.0
/nix/store/ifllfbjzx4scikk0ijmnd1g17jl7avsp-python3.6-dropbox-9.1.0
```
