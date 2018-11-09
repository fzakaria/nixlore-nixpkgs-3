From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdns-recursor: 4.1.4 -> 4.1.6
Date: Fri, 09 Nov 2018 12:37:06 +0000
Message-ID: <50016.c437347456@nixpkgs.nixlore.dev>
In-Reply-To: <50016@nixpkgs.nixlore.dev>
References: <50016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50016#issuecomment-437347456
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50016&attempt_id=803bf11b-9b27-437f-9889-fe54a19588a0)

Attempted: pdns-recursor

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/kfislmz3h81pn6dza4cj0222r5mbmvbi-pdns-recursor-4.1.6
shrinking /nix/store/kfislmz3h81pn6dza4cj0222r5mbmvbi-pdns-recursor-4.1.6/sbin/pdns_recursor
shrinking /nix/store/kfislmz3h81pn6dza4cj0222r5mbmvbi-pdns-recursor-4.1.6/bin/rec_control
gzipping man pages under /nix/store/kfislmz3h81pn6dza4cj0222r5mbmvbi-pdns-recursor-4.1.6/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kfislmz3h81pn6dza4cj0222r5mbmvbi-pdns-recursor-4.1.6/bin  /nix/store/kfislmz3h81pn6dza4cj0222r5mbmvbi-pdns-recursor-4.1.6/sbin
patching script interpreter paths in /nix/store/kfislmz3h81pn6dza4cj0222r5mbmvbi-pdns-recursor-4.1.6
checking for references to /build in /nix/store/kfislmz3h81pn6dza4cj0222r5mbmvbi-pdns-recursor-4.1.6...
moving /nix/store/kfislmz3h81pn6dza4cj0222r5mbmvbi-pdns-recursor-4.1.6/sbin/* to /nix/store/kfislmz3h81pn6dza4cj0222r5mbmvbi-pdns-recursor-4.1.6/bin
/nix/store/kfislmz3h81pn6dza4cj0222r5mbmvbi-pdns-recursor-4.1.6
```
