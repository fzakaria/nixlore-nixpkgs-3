From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus_2: 2.3.2 -> 2.4.3
Date: Tue, 09 Oct 2018 22:33:54 +0000
Message-ID: <48118.c428376253@nixpkgs.nixlore.dev>
In-Reply-To: <48118@nixpkgs.nixlore.dev>
References: <48118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48118#issuecomment-428376253
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48118&attempt_id=42b4a2f5-2cd7-4d6f-8ae8-c5ad456e9da6)

Attempted: prometheus_2

Partial log (click to expand)
```
installing
post-installation fixup
Moving /nix/store/a1kclhyvcf1w5ls4cw5vf0xbcqll7iml-prometheus-2.4.3-bin/share/doc to /nix/store/31a9bq89bshkqnh3wiics241x8cdqms6-prometheus-2.4.3/share/doc
Removing empty /nix/store/a1kclhyvcf1w5ls4cw5vf0xbcqll7iml-prometheus-2.4.3-bin/share/ and (possibly) its parents
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/a1kclhyvcf1w5ls4cw5vf0xbcqll7iml-prometheus-2.4.3-bin/bin
patching script interpreter paths in /nix/store/a1kclhyvcf1w5ls4cw5vf0xbcqll7iml-prometheus-2.4.3-bin
strip is /nix/store/9xjkb4xz0b5lmizij9ppxy7lkxdxhx6b-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/31a9bq89bshkqnh3wiics241x8cdqms6-prometheus-2.4.3
/nix/store/a1kclhyvcf1w5ls4cw5vf0xbcqll7iml-prometheus-2.4.3-bin
```
