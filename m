From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss_pam_ldapd: 0.9.7 -> 0.9.10
Date: Thu, 06 Sep 2018 23:06:56 +0000
Message-ID: <46226.c419269865@nixpkgs.nixlore.dev>
In-Reply-To: <46226@nixpkgs.nixlore.dev>
References: <46226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46226#issuecomment-419269865
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46226&attempt_id=6bc96e3f-0141-43eb-9443-f0e03baa51dd)

Attempted: nss_pam_ldapd

Partial log (click to expand)
```
shrinking /nix/store/fma1sd8z55a4w9mmj24i6jbyx7s8f31n-nss-pam-ldapd-0.9.10/sbin/.nslcd-wrapped
gzipping man pages under /nix/store/fma1sd8z55a4w9mmj24i6jbyx7s8f31n-nss-pam-ldapd-0.9.10/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fma1sd8z55a4w9mmj24i6jbyx7s8f31n-nss-pam-ldapd-0.9.10/lib  /nix/store/fma1sd8z55a4w9mmj24i6jbyx7s8f31n-nss-pam-ldapd-0.9.10/bin  /nix/store/fma1sd8z55a4w9mmj24i6jbyx7s8f31n-nss-pam-ldapd-0.9.10/sbin
patching script interpreter paths in /nix/store/fma1sd8z55a4w9mmj24i6jbyx7s8f31n-nss-pam-ldapd-0.9.10
/nix/store/fma1sd8z55a4w9mmj24i6jbyx7s8f31n-nss-pam-ldapd-0.9.10/share/nslcd-utils/chsh.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/6b6lzbq74g95j8qlbrdjzkn2ghh81mgy-python-2.7.15/bin/python"
/nix/store/fma1sd8z55a4w9mmj24i6jbyx7s8f31n-nss-pam-ldapd-0.9.10/share/nslcd-utils/getent.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/6b6lzbq74g95j8qlbrdjzkn2ghh81mgy-python-2.7.15/bin/python"
checking for references to /build in /nix/store/fma1sd8z55a4w9mmj24i6jbyx7s8f31n-nss-pam-ldapd-0.9.10...
moving /nix/store/fma1sd8z55a4w9mmj24i6jbyx7s8f31n-nss-pam-ldapd-0.9.10/sbin/* to /nix/store/fma1sd8z55a4w9mmj24i6jbyx7s8f31n-nss-pam-ldapd-0.9.10/bin
/nix/store/fma1sd8z55a4w9mmj24i6jbyx7s8f31n-nss-pam-ldapd-0.9.10
```
