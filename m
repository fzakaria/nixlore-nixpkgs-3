From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uftrace: init at 0.9
Date: Mon, 01 Oct 2018 15:18:48 +0000
Message-ID: <47117.c425946935@nixpkgs.nixlore.dev>
In-Reply-To: <47117@nixpkgs.nixlore.dev>
References: <47117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47117#issuecomment-425946935
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47117&attempt_id=6b2b244b-b9db-4b68-96f0-0491ec9d9a7b)

Attempted: uftrace

Partial log (click to expand)
```
shrinking /nix/store/nbggmy8zcjnablbp4cqqzdnqf338bls4-uftrace-0.9/lib/libmcount-single.so
shrinking /nix/store/nbggmy8zcjnablbp4cqqzdnqf338bls4-uftrace-0.9/lib/libmcount-fast.so
shrinking /nix/store/nbggmy8zcjnablbp4cqqzdnqf338bls4-uftrace-0.9/lib/libmcount-nop.so
shrinking /nix/store/nbggmy8zcjnablbp4cqqzdnqf338bls4-uftrace-0.9/lib/libmcount.so
shrinking /nix/store/nbggmy8zcjnablbp4cqqzdnqf338bls4-uftrace-0.9/bin/uftrace
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nbggmy8zcjnablbp4cqqzdnqf338bls4-uftrace-0.9/lib  /nix/store/nbggmy8zcjnablbp4cqqzdnqf338bls4-uftrace-0.9/bin
patching script interpreter paths in /nix/store/nbggmy8zcjnablbp4cqqzdnqf338bls4-uftrace-0.9
checking for references to /build in /nix/store/nbggmy8zcjnablbp4cqqzdnqf338bls4-uftrace-0.9...
/nix/store/nbggmy8zcjnablbp4cqqzdnqf338bls4-uftrace-0.9
```
