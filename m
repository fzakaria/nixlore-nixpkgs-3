From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bowtie2: 2.3.4.2 -> 2.3.4.3
Date: Thu, 04 Oct 2018 05:05:48 +0000
Message-ID: <47845.c426886645@nixpkgs.nixlore.dev>
In-Reply-To: <47845@nixpkgs.nixlore.dev>
References: <47845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47845#issuecomment-426886645
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47845&attempt_id=aab2f440-69d4-4efb-857a-cbb991b97cf8)

Attempted: bowtie2

Partial log (click to expand)
```
/nix/store/f2lp21azk4w88f17zgf4mji64agb18ga-bash-4.4-p23/bin/bash: which: command not found
mkdir -p /nix/store/zxc100q46z3p334lriq3kp2bi51q12lv-bowtie2-2.3.4.3/bin
for file in bowtie2-build-s bowtie2-build-l bowtie2-align-s bowtie2-align-l bowtie2-inspect-s bowtie2-inspect-l bowtie2-inspect bowtie2-build bowtie2 ; do \
        cp -f $file /nix/store/zxc100q46z3p334lriq3kp2bi51q12lv-bowtie2-2.3.4.3/bin ; \
done
post-installation fixup
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zxc100q46z3p334lriq3kp2bi51q12lv-bowtie2-2.3.4.3/bin
patching script interpreter paths in /nix/store/zxc100q46z3p334lriq3kp2bi51q12lv-bowtie2-2.3.4.3
/nix/store/zxc100q46z3p334lriq3kp2bi51q12lv-bowtie2-2.3.4.3
```
