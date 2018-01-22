From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bowtie2: 2.3.3.1 -> 2.3.4
Date: Mon, 22 Jan 2018 14:14:43 +0000
Message-ID: <34141.r90483570@nixpkgs.nixlore.dev>
In-Reply-To: <34141@nixpkgs.nixlore.dev>
References: <34141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34141#pullrequestreview-90483570
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-darwin

```
/nix/store/4cvvpbqdkrb0hr4p47q3s9l2a6k04y1g-bash-4.4-p12/bin/bash: which: command not found
mkdir -p /nix/store/lpnwvb7lnpaaksf999hh2bkr51zh8n5n-bowtie2-2.3.4/bin
for file in bowtie2-build-s bowtie2-build-l bowtie2-align-s bowtie2-align-l bowtie2-inspect-s bowtie2-inspect-l bowtie2-inspect bowtie2-build bowtie2 ; do \
	cp -f $file /nix/store/lpnwvb7lnpaaksf999hh2bkr51zh8n5n-bowtie2-2.3.4/bin ; \
done
post-installation fixup
strip is /nix/store/i1zz228nl3bljcbb83fq0rq7lr7nvv4y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/lpnwvb7lnpaaksf999hh2bkr51zh8n5n-bowtie2-2.3.4/bin
patching script interpreter paths in /nix/store/lpnwvb7lnpaaksf999hh2bkr51zh8n5n-bowtie2-2.3.4
/nix/store/lpnwvb7lnpaaksf999hh2bkr51zh8n5n-bowtie2-2.3.4
```
