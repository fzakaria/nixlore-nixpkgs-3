From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ace: 6.5.1 -> 6.5.2
Date: Tue, 25 Sep 2018 14:31:04 +0000
Message-ID: <47322.c424366970@nixpkgs.nixlore.dev>
In-Reply-To: <47322@nixpkgs.nixlore.dev>
References: <47322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47322#issuecomment-424366970
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47322&attempt_id=58eb1030-b9a5-4543-a2f0-5db2ae7c720b)

Attempted: ace

Partial log (click to expand)
```
shrinking /nix/store/rx2vybhw95lv88nhmp19q76ljdp85mfx-ace-6.5.2/lib/libACE.so.6.5.2
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rx2vybhw95lv88nhmp19q76ljdp85mfx-ace-6.5.2/lib  /nix/store/rx2vybhw95lv88nhmp19q76ljdp85mfx-ace-6.5.2/bin
patching script interpreter paths in /nix/store/rx2vybhw95lv88nhmp19q76ljdp85mfx-ace-6.5.2
/nix/store/rx2vybhw95lv88nhmp19q76ljdp85mfx-ace-6.5.2/share/ace/bin/depgen.pl: interpreter directive changed from " /usr/bin/perl" to "/nix/store/w48isnsy2535w5iry1xzw9rbsd5sxfsn-perl-5.28.0/bin/perl"
/nix/store/rx2vybhw95lv88nhmp19q76ljdp85mfx-ace-6.5.2/share/ace/bin/add_rel_link.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/rx2vybhw95lv88nhmp19q76ljdp85mfx-ace-6.5.2/share/ace/bin/mpc.pl: interpreter directive changed from " /usr/bin/perl" to "/nix/store/w48isnsy2535w5iry1xzw9rbsd5sxfsn-perl-5.28.0/bin/perl"
/nix/store/rx2vybhw95lv88nhmp19q76ljdp85mfx-ace-6.5.2/share/ace/bin/mwc.pl: interpreter directive changed from " /usr/bin/perl" to "/nix/store/w48isnsy2535w5iry1xzw9rbsd5sxfsn-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/rx2vybhw95lv88nhmp19q76ljdp85mfx-ace-6.5.2...
/nix/store/rx2vybhw95lv88nhmp19q76ljdp85mfx-ace-6.5.2
```
