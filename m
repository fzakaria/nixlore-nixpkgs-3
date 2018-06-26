From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agedu: init at 20180522.5b12791
Date: Tue, 26 Jun 2018 16:40:46 +0000
Message-ID: <42538.c400382781@nixpkgs.nixlore.dev>
In-Reply-To: <42538@nixpkgs.nixlore.dev>
References: <42538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42538#issuecomment-400382781
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42538&attempt_id=672152c2-728b-4806-9472-c11e6d67d13a)

Attempted: agedu

Partial log (click to expand)
```
make[1]: Leaving directory '/build/agedu-5b12791'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bwcaz9b2z3wcf1s1xmr0gp9dwpyrajvn-agedu-20180522.5b12791
shrinking /nix/store/bwcaz9b2z3wcf1s1xmr0gp9dwpyrajvn-agedu-20180522.5b12791/bin/agedu
gzipping man pages under /nix/store/bwcaz9b2z3wcf1s1xmr0gp9dwpyrajvn-agedu-20180522.5b12791/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bwcaz9b2z3wcf1s1xmr0gp9dwpyrajvn-agedu-20180522.5b12791/bin
patching script interpreter paths in /nix/store/bwcaz9b2z3wcf1s1xmr0gp9dwpyrajvn-agedu-20180522.5b12791
checking for references to /build in /nix/store/bwcaz9b2z3wcf1s1xmr0gp9dwpyrajvn-agedu-20180522.5b12791...
/nix/store/bwcaz9b2z3wcf1s1xmr0gp9dwpyrajvn-agedu-20180522.5b12791
```
