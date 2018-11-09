From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.google_cloud_speech: 0.35.0 -> 0.36.0
Date: Fri, 09 Nov 2018 07:04:22 +0000
Message-ID: <49992.c437269606@nixpkgs.nixlore.dev>
In-Reply-To: <49992@nixpkgs.nixlore.dev>
References: <49992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49992#issuecomment-437269606
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49992&attempt_id=39eada1e-f159-41d2-9526-0b5e9dda85fa)

Attempted: python36Packages.google_cloud_speech

Partial log (click to expand)
```
Requirement already satisfied: urllib3<1.24,>=1.21.1 in /nix/store/3i735znivwmy0lbrv6rb6wdrchavi4ss-python3.6-urllib3-1.23/lib/python3.6/site-packages (from requests<3.0.0dev,>=2.18.0->google-api-core[grpc]<2.0.0dev,>=0.1.4->google-cloud-speech==0.36.0) (1.23)
Requirement already satisfied: pyasn1<0.5.0,>=0.4.1 in /nix/store/x8cd1yx1sq27crkx37xi2j97aaq6pxml-python3.6-pyasn1-0.4.4/lib/python3.6/site-packages (from pyasn1-modules>=0.2.1->google-auth<2.0.0dev,>=0.4.0->google-api-core[grpc]<2.0.0dev,>=0.1.4->google-cloud-speech==0.36.0) (0.4.4)
Installing collected packages: google-cloud-speech
Successfully installed google-cloud-speech-0.36.0
/private/tmp/nix-build-python3.6-google-cloud-speech-0.36.0.drv-0/google-cloud-speech-0.36.0
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/p59syqvvpry6fy4nsbgnkfhc5nnp0x4z-python3.6-google-cloud-speech-0.36.0/lib
patching script interpreter paths in /nix/store/p59syqvvpry6fy4nsbgnkfhc5nnp0x4z-python3.6-google-cloud-speech-0.36.0
/nix/store/p59syqvvpry6fy4nsbgnkfhc5nnp0x4z-python3.6-google-cloud-speech-0.36.0
```
