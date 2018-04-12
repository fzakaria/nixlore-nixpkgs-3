From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knot-dns: 2.6.5 -> 2.6.6
Date: Thu, 12 Apr 2018 14:05:53 +0000
Message-ID: <38846.c380817125@nixpkgs.nixlore.dev>
In-Reply-To: <38846@nixpkgs.nixlore.dev>
References: <38846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38846#issuecomment-380817125
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38846&attempt_id=0ee3c688-1e08-4f9c-be8c-1c58826baadc)

Attempted: knot-dns

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/d3qddvgg01fps9i3p69lq8l2fhm5lxx2-knot-dns-2.6.6-bin/bin  /nix/store/d3qddvgg01fps9i3p69lq8l2fhm5lxx2-knot-dns-2.6.6-bin/sbin
patching script interpreter paths in /nix/store/d3qddvgg01fps9i3p69lq8l2fhm5lxx2-knot-dns-2.6.6-bin
moving /nix/store/d3qddvgg01fps9i3p69lq8l2fhm5lxx2-knot-dns-2.6.6-bin/sbin/* to /nix/store/d3qddvgg01fps9i3p69lq8l2fhm5lxx2-knot-dns-2.6.6-bin/bin
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/4x5d12fpmhcwzl819jrp82rwny47zgd9-knot-dns-2.6.6/lib
patching script interpreter paths in /nix/store/4x5d12fpmhcwzl819jrp82rwny47zgd9-knot-dns-2.6.6
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/pvykp3jf7c3r0qlcr9h3qndph8wv3189-knot-dns-2.6.6-dev/lib
patching script interpreter paths in /nix/store/pvykp3jf7c3r0qlcr9h3qndph8wv3189-knot-dns-2.6.6-dev
/nix/store/d3qddvgg01fps9i3p69lq8l2fhm5lxx2-knot-dns-2.6.6-bin
```
