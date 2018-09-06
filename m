From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss_pam_ldapd: 0.9.7 -> 0.9.10
Date: Thu, 06 Sep 2018 23:18:21 +0000
Message-ID: <46226.c419271905@nixpkgs.nixlore.dev>
In-Reply-To: <46226@nixpkgs.nixlore.dev>
References: <46226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46226#issuecomment-419271905
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46226&attempt_id=18ae202d-006e-498e-b8d6-53e2e8f93101)

Attempted: nss_pam_ldapd

Partial log (click to expand)
```
shrinking /nix/store/s7wwvlqc2p6kazlbqv3zc0mrw839945l-nss-pam-ldapd-0.9.10/lib/libnss_ldap.so.2
gzipping man pages under /nix/store/s7wwvlqc2p6kazlbqv3zc0mrw839945l-nss-pam-ldapd-0.9.10/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s7wwvlqc2p6kazlbqv3zc0mrw839945l-nss-pam-ldapd-0.9.10/lib  /nix/store/s7wwvlqc2p6kazlbqv3zc0mrw839945l-nss-pam-ldapd-0.9.10/bin  /nix/store/s7wwvlqc2p6kazlbqv3zc0mrw839945l-nss-pam-ldapd-0.9.10/sbin
patching script interpreter paths in /nix/store/s7wwvlqc2p6kazlbqv3zc0mrw839945l-nss-pam-ldapd-0.9.10
/nix/store/s7wwvlqc2p6kazlbqv3zc0mrw839945l-nss-pam-ldapd-0.9.10/share/nslcd-utils/chsh.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/imv54r70hay2sjrbjiw9l5hhmq3zdkkx-python-2.7.15/bin/python"
/nix/store/s7wwvlqc2p6kazlbqv3zc0mrw839945l-nss-pam-ldapd-0.9.10/share/nslcd-utils/getent.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/imv54r70hay2sjrbjiw9l5hhmq3zdkkx-python-2.7.15/bin/python"
checking for references to /build in /nix/store/s7wwvlqc2p6kazlbqv3zc0mrw839945l-nss-pam-ldapd-0.9.10...
moving /nix/store/s7wwvlqc2p6kazlbqv3zc0mrw839945l-nss-pam-ldapd-0.9.10/sbin/* to /nix/store/s7wwvlqc2p6kazlbqv3zc0mrw839945l-nss-pam-ldapd-0.9.10/bin
/nix/store/s7wwvlqc2p6kazlbqv3zc0mrw839945l-nss-pam-ldapd-0.9.10
```
