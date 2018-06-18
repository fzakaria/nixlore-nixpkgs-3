From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Opensmtpd dovecot fix backport
Date: Mon, 18 Jun 2018 16:28:28 +0000
Message-ID: <42168.c398114114@nixpkgs.nixlore.dev>
In-Reply-To: <42168@nixpkgs.nixlore.dev>
References: <42168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42168#issuecomment-398114114
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42168&attempt_id=48dd9548-b884-40b6-89c3-1e2c563ef008)

Attempted: opensmtpd

Partial log (click to expand)
```
shrinking /nix/store/nknrm3gk0m64pa785vbk2y0r85vy0r0q-opensmtpd-6.0.3p1/libexec/opensmtpd/mail.local
shrinking /nix/store/nknrm3gk0m64pa785vbk2y0r85vy0r0q-opensmtpd-6.0.3p1/sbin/smtpctl
shrinking /nix/store/nknrm3gk0m64pa785vbk2y0r85vy0r0q-opensmtpd-6.0.3p1/sbin/smtpd
gzipping man pages under /nix/store/nknrm3gk0m64pa785vbk2y0r85vy0r0q-opensmtpd-6.0.3p1/share/man/
strip is /nix/store/ppn001bfygzlqx4h50n9zgxc3kqv2d6k-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/nknrm3gk0m64pa785vbk2y0r85vy0r0q-opensmtpd-6.0.3p1/libexec  /nix/store/nknrm3gk0m64pa785vbk2y0r85vy0r0q-opensmtpd-6.0.3p1/bin  /nix/store/nknrm3gk0m64pa785vbk2y0r85vy0r0q-opensmtpd-6.0.3p1/sbin
patching script interpreter paths in /nix/store/nknrm3gk0m64pa785vbk2y0r85vy0r0q-opensmtpd-6.0.3p1
checking for references to /build in /nix/store/nknrm3gk0m64pa785vbk2y0r85vy0r0q-opensmtpd-6.0.3p1...
moving /nix/store/nknrm3gk0m64pa785vbk2y0r85vy0r0q-opensmtpd-6.0.3p1/sbin/* to /nix/store/nknrm3gk0m64pa785vbk2y0r85vy0r0q-opensmtpd-6.0.3p1/bin
/nix/store/nknrm3gk0m64pa785vbk2y0r85vy0r0q-opensmtpd-6.0.3p1
```
