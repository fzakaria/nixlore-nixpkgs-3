From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abcm2ps: 8.13.18 -> 8.13.19
Date: Wed, 24 Jan 2018 05:56:41 +0000
Message-ID: <34196.r91071184@nixpkgs.nixlore.dev>
In-Reply-To: <34196@nixpkgs.nixlore.dev>
References: <34196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34196#pullrequestreview-91071184
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success for system: x86_64-darwin

```
for f in ./*.abc ./*.eps ./*.txt; do \
	install -m 644 $f /nix/store/w0r177w1y2cd3a4lq6ysi9ihkv131mh4-abcm2ps-8.13.19/doc/abcm2ps; \
done
glibPreFixupPhase
post-installation fixup
moving /nix/store/w0r177w1y2cd3a4lq6ysi9ihkv131mh4-abcm2ps-8.13.19/doc to /nix/store/w0r177w1y2cd3a4lq6ysi9ihkv131mh4-abcm2ps-8.13.19/share/doc
strip is /nix/store/i1zz228nl3bljcbb83fq0rq7lr7nvv4y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/w0r177w1y2cd3a4lq6ysi9ihkv131mh4-abcm2ps-8.13.19/bin
patching script interpreter paths in /nix/store/w0r177w1y2cd3a4lq6ysi9ihkv131mh4-abcm2ps-8.13.19
/nix/store/w0r177w1y2cd3a4lq6ysi9ihkv131mh4-abcm2ps-8.13.19
```
