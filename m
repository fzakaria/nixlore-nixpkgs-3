From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bowtie2: 2.3.4.1 -> 2.3.4.2
Date: Fri, 17 Aug 2018 14:08:51 +0000
Message-ID: <45263.c413877786@nixpkgs.nixlore.dev>
In-Reply-To: <45263@nixpkgs.nixlore.dev>
References: <45263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45263#issuecomment-413877786
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45263&attempt_id=bc2eae52-fc32-4cf2-8b7d-5d4fe0f65e29)

Attempted: bowtie2

Partial log (click to expand)
```
/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/bash: which: command not found
mkdir -p /nix/store/zihj7xnfniy56q7mwfws2pbik7935r44-bowtie2-2.3.4.2/bin
for file in bowtie2-build-s bowtie2-build-l bowtie2-align-s bowtie2-align-l bowtie2-inspect-s bowtie2-inspect-l bowtie2-inspect bowtie2-build bowtie2 ; do \
        cp -f $file /nix/store/zihj7xnfniy56q7mwfws2pbik7935r44-bowtie2-2.3.4.2/bin ; \
done
post-installation fixup
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/zihj7xnfniy56q7mwfws2pbik7935r44-bowtie2-2.3.4.2/bin
patching script interpreter paths in /nix/store/zihj7xnfniy56q7mwfws2pbik7935r44-bowtie2-2.3.4.2
/nix/store/zihj7xnfniy56q7mwfws2pbik7935r44-bowtie2-2.3.4.2
```
