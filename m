From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_krb5: 4.7 -> 4.8
Date: Wed, 21 Mar 2018 08:28:49 +0000
Message-ID: <37541.c374863586@nixpkgs.nixlore.dev>
In-Reply-To: <37541@nixpkgs.nixlore.dev>
References: <37541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37541#issuecomment-374863586
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37541&attempt_id=1fbb6ed9-a7e7-4029-bfbb-2e322dcbdb7e)

Attempted: pam_krb5

Partial log (click to expand)
```
make[1]: Leaving directory '/build/pam-krb5-4.8'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lbmm10zm3yif6n33xvw5irzhzsqkwk7b-pam-krb5-4.8
shrinking /nix/store/lbmm10zm3yif6n33xvw5irzhzsqkwk7b-pam-krb5-4.8/lib/security/pam_krb5.so
gzipping man pages under /nix/store/lbmm10zm3yif6n33xvw5irzhzsqkwk7b-pam-krb5-4.8/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/lbmm10zm3yif6n33xvw5irzhzsqkwk7b-pam-krb5-4.8/lib
patching script interpreter paths in /nix/store/lbmm10zm3yif6n33xvw5irzhzsqkwk7b-pam-krb5-4.8
checking for references to /build in /nix/store/lbmm10zm3yif6n33xvw5irzhzsqkwk7b-pam-krb5-4.8...
/nix/store/lbmm10zm3yif6n33xvw5irzhzsqkwk7b-pam-krb5-4.8
```
