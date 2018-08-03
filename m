From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcal: 1.8 -> 1.9
Date: Fri, 03 Aug 2018 07:53:13 +0000
Message-ID: <44387.c410175387@nixpkgs.nixlore.dev>
In-Reply-To: <44387@nixpkgs.nixlore.dev>
References: <44387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44387#issuecomment-410175387
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44387&attempt_id=2be8028f-b02b-42fb-9f11-15de5cc93780)

Attempted: bcal

Partial log (click to expand)
```
gzip -c bcal.1 > bcal.1.gz
install -m 0644 bcal.1.gz /nix/store/203j8s0mvpc65x7403k06lfyzq676l2q-bcal-1.9/share/man/man1
install -m 0644 README.md /nix/store/203j8s0mvpc65x7403k06lfyzq676l2q-bcal-1.9/share/doc/bcal
rm -f bcal.1.gz
post-installation fixup
gzipping man pages under /nix/store/203j8s0mvpc65x7403k06lfyzq676l2q-bcal-1.9/share/man/
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/203j8s0mvpc65x7403k06lfyzq676l2q-bcal-1.9/bin
patching script interpreter paths in /nix/store/203j8s0mvpc65x7403k06lfyzq676l2q-bcal-1.9
/nix/store/203j8s0mvpc65x7403k06lfyzq676l2q-bcal-1.9
```
