From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_krb5: 4.7 -> 4.8
Date: Wed, 21 Mar 2018 08:29:04 +0000
Message-ID: <37541.c374863626@nixpkgs.nixlore.dev>
In-Reply-To: <37541@nixpkgs.nixlore.dev>
References: <37541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37541#issuecomment-374863626
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37541&attempt_id=b019dfff-6810-4ce5-a4f2-88a5489209bf)

Attempted: pam_krb5

Partial log (click to expand)
```
make[1]: Leaving directory '/build/pam-krb5-4.8'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wkqpdksylcv8vjk6473lb2p5mmj5i3cq-pam-krb5-4.8
shrinking /nix/store/wkqpdksylcv8vjk6473lb2p5mmj5i3cq-pam-krb5-4.8/lib/security/pam_krb5.so
gzipping man pages under /nix/store/wkqpdksylcv8vjk6473lb2p5mmj5i3cq-pam-krb5-4.8/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wkqpdksylcv8vjk6473lb2p5mmj5i3cq-pam-krb5-4.8/lib
patching script interpreter paths in /nix/store/wkqpdksylcv8vjk6473lb2p5mmj5i3cq-pam-krb5-4.8
checking for references to /build in /nix/store/wkqpdksylcv8vjk6473lb2p5mmj5i3cq-pam-krb5-4.8...
/nix/store/wkqpdksylcv8vjk6473lb2p5mmj5i3cq-pam-krb5-4.8
```
