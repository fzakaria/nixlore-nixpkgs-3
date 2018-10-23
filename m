From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syslogng: 3.17.2 -> 3.18.1
Date: Tue, 23 Oct 2018 14:50:08 +0000
Message-ID: <48883.c432279136@nixpkgs.nixlore.dev>
In-Reply-To: <48883@nixpkgs.nixlore.dev>
References: <48883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48883#issuecomment-432279136
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48883&attempt_id=539d0732-65a5-408c-808d-56247c495a96)

Attempted: syslogng

Partial log (click to expand)
```
/nix/store/jm3wq4j75fwjl9n8i9gjl347j2azdmjf-syslog-ng-3.18.1/sbin/syslog-ng-debun: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/jm3wq4j75fwjl9n8i9gjl347j2azdmjf-syslog-ng-3.18.1/bin/update-patterndb: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/jm3wq4j75fwjl9n8i9gjl347j2azdmjf-syslog-ng-3.18.1...
moving /nix/store/jm3wq4j75fwjl9n8i9gjl347j2azdmjf-syslog-ng-3.18.1/sbin/* to /nix/store/jm3wq4j75fwjl9n8i9gjl347j2azdmjf-syslog-ng-3.18.1/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/d1gi2cqi1nnbz9zpd1kxcjlaj7kqrj9j-syslog-ng-3.18.1-man
gzipping man pages under /nix/store/d1gi2cqi1nnbz9zpd1kxcjlaj7kqrj9j-syslog-ng-3.18.1-man/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/d1gi2cqi1nnbz9zpd1kxcjlaj7kqrj9j-syslog-ng-3.18.1-man
checking for references to /build in /nix/store/d1gi2cqi1nnbz9zpd1kxcjlaj7kqrj9j-syslog-ng-3.18.1-man...
/nix/store/jm3wq4j75fwjl9n8i9gjl347j2azdmjf-syslog-ng-3.18.1
```
