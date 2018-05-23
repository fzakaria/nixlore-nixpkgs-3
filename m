From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: 7.6p1 -> 7.7p1
Date: Wed, 23 May 2018 06:23:06 +0000
Message-ID: <40967.c391233885@nixpkgs.nixlore.dev>
In-Reply-To: <40967@nixpkgs.nixlore.dev>
References: <40967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40967#issuecomment-391233885
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40967&attempt_id=741ec070-f5aa-405e-aa8d-09ee20499189)

Attempted: openssh

Partial log (click to expand)
```
/nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c -m 644 sftp-server.8.out /nix/store/n0kwlyfbnrn5axpxvlybyr67lmp7dcm6-openssh-7.7p1/share/man/man8/sftp-server.8
/nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c -m 644 ssh-keysign.8.out /nix/store/n0kwlyfbnrn5axpxvlybyr67lmp7dcm6-openssh-7.7p1/share/man/man8/ssh-keysign.8
/nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/install -c -m 644 ssh-pkcs11-helper.8.out /nix/store/n0kwlyfbnrn5axpxvlybyr67lmp7dcm6-openssh-7.7p1/share/man/man8/ssh-pkcs11-helper.8
/nix/store/5lkrw9dnsgy62qm1ampvww1c5n1pdm4b-coreutils-8.29/bin/mkdir -p /nix/store/n0kwlyfbnrn5axpxvlybyr67lmp7dcm6-openssh-7.7p1/etc/ssh
post-installation fixup
gzipping man pages under /nix/store/n0kwlyfbnrn5axpxvlybyr67lmp7dcm6-openssh-7.7p1/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/n0kwlyfbnrn5axpxvlybyr67lmp7dcm6-openssh-7.7p1/libexec  /nix/store/n0kwlyfbnrn5axpxvlybyr67lmp7dcm6-openssh-7.7p1/bin
patching script interpreter paths in /nix/store/n0kwlyfbnrn5axpxvlybyr67lmp7dcm6-openssh-7.7p1
/nix/store/n0kwlyfbnrn5axpxvlybyr67lmp7dcm6-openssh-7.7p1/bin/ssh-copy-id: interpreter directive changed from "/bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
```
