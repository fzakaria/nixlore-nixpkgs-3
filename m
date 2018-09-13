From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-dovecot-exporter: 0.1.1 -> 0.1.3
Date: Thu, 13 Sep 2018 19:21:19 +0000
Message-ID: <46620.c421122218@nixpkgs.nixlore.dev>
In-Reply-To: <46620@nixpkgs.nixlore.dev>
References: <46620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46620#issuecomment-421122218
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46620&attempt_id=e19fc3f2-27f0-44b2-ac2d-83a555f8a114)

Attempted: prometheus-dovecot-exporter

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yhj0cfxndlj1nridk1b4rxm2zg3q894q-dovecot_exporter-0.1.3-bin
shrinking /nix/store/yhj0cfxndlj1nridk1b4rxm2zg3q894q-dovecot_exporter-0.1.3-bin/bin/dovecot_exporter
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yhj0cfxndlj1nridk1b4rxm2zg3q894q-dovecot_exporter-0.1.3-bin/bin
patching script interpreter paths in /nix/store/yhj0cfxndlj1nridk1b4rxm2zg3q894q-dovecot_exporter-0.1.3-bin
checking for references to /build in /nix/store/yhj0cfxndlj1nridk1b4rxm2zg3q894q-dovecot_exporter-0.1.3-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/yhj0cfxndlj1nridk1b4rxm2zg3q894q-dovecot_exporter-0.1.3-bin
```
