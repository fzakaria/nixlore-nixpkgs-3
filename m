From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgnurl: 7.54.1 -> 7.61.1.
Date: Tue, 23 Oct 2018 20:31:32 +0000
Message-ID: <48792.c432408121@nixpkgs.nixlore.dev>
In-Reply-To: <48792@nixpkgs.nixlore.dev>
References: <48792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48792#issuecomment-432408121
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48792&attempt_id=cdf23d4a-a9d8-4585-942e-27687d052cc9)

Attempted: gnunet

Partial log (click to expand)
```
shrinking /nix/store/im99fh94r6dianvxvjbck0cm6srp6gpz-gnunet-0.10.1/bin/gnunet-vpn
gzipping man pages under /nix/store/im99fh94r6dianvxvjbck0cm6srp6gpz-gnunet-0.10.1/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/im99fh94r6dianvxvjbck0cm6srp6gpz-gnunet-0.10.1/lib  /nix/store/im99fh94r6dianvxvjbck0cm6srp6gpz-gnunet-0.10.1/bin
patching script interpreter paths in /nix/store/im99fh94r6dianvxvjbck0cm6srp6gpz-gnunet-0.10.1
/nix/store/im99fh94r6dianvxvjbck0cm6srp6gpz-gnunet-0.10.1/bin/gnunet-download-manager.scm: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/im99fh94r6dianvxvjbck0cm6srp6gpz-gnunet-0.10.1/bin/gnunet-gns-proxy-setup-ca: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/im99fh94r6dianvxvjbck0cm6srp6gpz-gnunet-0.10.1/bin/gnunet-gns-import.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/im99fh94r6dianvxvjbck0cm6srp6gpz-gnunet-0.10.1...
/nix/store/im99fh94r6dianvxvjbck0cm6srp6gpz-gnunet-0.10.1
```
