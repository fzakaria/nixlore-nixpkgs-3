From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helmfile: init at 0.16.0
Date: Tue, 22 May 2018 16:36:38 +0000
Message-ID: <40814.c391057798@nixpkgs.nixlore.dev>
In-Reply-To: <40814@nixpkgs.nixlore.dev>
References: <40814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40814#issuecomment-391057798
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40814&attempt_id=17aac25e-1892-4d76-8245-4abf3ed0eebf)

Attempted: helmfile

Partial log (click to expand)
```
/private/tmp/nix-build-helmfile-0.16.0.drv-0/go /private/tmp/nix-build-helmfile-0.16.0.drv-0
/private/tmp/nix-build-helmfile-0.16.0.drv-0
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/p4imbrdwi30hai4459vpn4lj1dfvqnv3-helmfile-0.16.0-bin/bin
patching script interpreter paths in /nix/store/p4imbrdwi30hai4459vpn4lj1dfvqnv3-helmfile-0.16.0-bin
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/x6vk1k6xaxa21wayj9h358zin3746yhy-helmfile-0.16.0
/nix/store/x6vk1k6xaxa21wayj9h358zin3746yhy-helmfile-0.16.0/share/go/src/github.com/roboll/helmfile/test/integration/run.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/p4imbrdwi30hai4459vpn4lj1dfvqnv3-helmfile-0.16.0-bin
```
