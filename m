From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stubby: 0.2.2 -> 0.2.3
Date: Mon, 14 May 2018 02:45:00 +0000
Message-ID: <40465.c388681777@nixpkgs.nixlore.dev>
In-Reply-To: <40465@nixpkgs.nixlore.dev>
References: <40465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40465#issuecomment-388681777
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40465&attempt_id=c2447b92-64a1-442e-b63a-5b6c88536e23)

Attempted: stubby

Partial log (click to expand)
```
make[2]: Leaving directory '/private/tmp/nix-build-stubby-0.2.3.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-stubby-0.2.3.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/a0r9k0r0vpwcknynss5ni6jd7jabihgi-stubby-0.2.3/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/a0r9k0r0vpwcknynss5ni6jd7jabihgi-stubby-0.2.3/bin  /nix/store/a0r9k0r0vpwcknynss5ni6jd7jabihgi-stubby-0.2.3/sbin
patching script interpreter paths in /nix/store/a0r9k0r0vpwcknynss5ni6jd7jabihgi-stubby-0.2.3
/nix/store/a0r9k0r0vpwcknynss5ni6jd7jabihgi-stubby-0.2.3/sbin/stubby-setdns-macos.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
moving /nix/store/a0r9k0r0vpwcknynss5ni6jd7jabihgi-stubby-0.2.3/sbin/* to /nix/store/a0r9k0r0vpwcknynss5ni6jd7jabihgi-stubby-0.2.3/bin
/nix/store/a0r9k0r0vpwcknynss5ni6jd7jabihgi-stubby-0.2.3
```
