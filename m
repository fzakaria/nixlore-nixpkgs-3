From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.thumbor: 6.5.1 -> 6.5.2
Date: Wed, 15 Aug 2018 12:11:24 +0000
Message-ID: <45062.c413179188@nixpkgs.nixlore.dev>
In-Reply-To: <45062@nixpkgs.nixlore.dev>
References: <45062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45062#issuecomment-413179188
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45062&attempt_id=1a6b229e-82f9-4b43-86d6-987018010f45)

Attempted: python2Packages.thumbor

The following builds were skipped because they don't evaluate on aarch64-linux: python3Packages.thumbor

Partial log (click to expand)
```
shrinking /nix/store/zyh8nlnh9mi3q97qhk5afrdbvqyb276p-python2.7-thumbor-6.5.2/lib/python2.7/site-packages/thumbor/ext/filters/_saturation.so
shrinking /nix/store/zyh8nlnh9mi3q97qhk5afrdbvqyb276p-python2.7-thumbor-6.5.2/lib/python2.7/site-packages/thumbor/ext/filters/_sharpen.so
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zyh8nlnh9mi3q97qhk5afrdbvqyb276p-python2.7-thumbor-6.5.2/lib  /nix/store/zyh8nlnh9mi3q97qhk5afrdbvqyb276p-python2.7-thumbor-6.5.2/bin
patching script interpreter paths in /nix/store/zyh8nlnh9mi3q97qhk5afrdbvqyb276p-python2.7-thumbor-6.5.2
checking for references to /build in /nix/store/zyh8nlnh9mi3q97qhk5afrdbvqyb276p-python2.7-thumbor-6.5.2...
wrapping `/nix/store/zyh8nlnh9mi3q97qhk5afrdbvqyb276p-python2.7-thumbor-6.5.2/bin/thumbor-config'...
wrapping `/nix/store/zyh8nlnh9mi3q97qhk5afrdbvqyb276p-python2.7-thumbor-6.5.2/bin/thumbor-url'...
wrapping `/nix/store/zyh8nlnh9mi3q97qhk5afrdbvqyb276p-python2.7-thumbor-6.5.2/bin/thumbor'...
/nix/store/zyh8nlnh9mi3q97qhk5afrdbvqyb276p-python2.7-thumbor-6.5.2
```
