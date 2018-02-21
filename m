From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abcm2ps: 8.13.19 -> 8.13.20
Date: Wed, 21 Feb 2018 23:47:25 +0000
Message-ID: <35302.c367517711@nixpkgs.nixlore.dev>
In-Reply-To: <35302@nixpkgs.nixlore.dev>
References: <35302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35302#issuecomment-367517711
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35302&attempt_id=9d725ee9-ac6b-4b33-b4cf-a30b2df4e3cc)

Partial log (click to expand)
```
for f in ./*.abc ./*.eps ./*.txt; do \
	install -m 644 $f /nix/store/b94rdggaiw4jinc3w1sa5wimzm1450kl-abcm2ps-8.13.20/doc/abcm2ps; \
done
glibPreFixupPhase
post-installation fixup
moving /nix/store/b94rdggaiw4jinc3w1sa5wimzm1450kl-abcm2ps-8.13.20/doc to /nix/store/b94rdggaiw4jinc3w1sa5wimzm1450kl-abcm2ps-8.13.20/share/doc
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/b94rdggaiw4jinc3w1sa5wimzm1450kl-abcm2ps-8.13.20/bin
patching script interpreter paths in /nix/store/b94rdggaiw4jinc3w1sa5wimzm1450kl-abcm2ps-8.13.20
/nix/store/b94rdggaiw4jinc3w1sa5wimzm1450kl-abcm2ps-8.13.20
```
