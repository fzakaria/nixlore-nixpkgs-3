From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syslogng: 3.16.1 -> 3.17.2
Date: Thu, 16 Aug 2018 18:52:53 +0000
Message-ID: <45131.c413648672@nixpkgs.nixlore.dev>
In-Reply-To: <45131@nixpkgs.nixlore.dev>
References: <45131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45131#issuecomment-413648672
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45131&attempt_id=e323e98d-ed12-47af-9fbd-e1cbe86db8cf)

Attempted: syslogng

Partial log (click to expand)
```
/nix/store/3bamgwwfd7f9lhxrgvjwqzj3rhs8pwjj-syslog-ng-3.17.2/bin/update-patterndb: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
/nix/store/3bamgwwfd7f9lhxrgvjwqzj3rhs8pwjj-syslog-ng-3.17.2/sbin/syslog-ng-debun: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/3bamgwwfd7f9lhxrgvjwqzj3rhs8pwjj-syslog-ng-3.17.2...
moving /nix/store/3bamgwwfd7f9lhxrgvjwqzj3rhs8pwjj-syslog-ng-3.17.2/sbin/* to /nix/store/3bamgwwfd7f9lhxrgvjwqzj3rhs8pwjj-syslog-ng-3.17.2/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/asyg0ara3g5safapmvas7qb93hzql55p-syslog-ng-3.17.2-man
gzipping man pages under /nix/store/asyg0ara3g5safapmvas7qb93hzql55p-syslog-ng-3.17.2-man/share/man/
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/asyg0ara3g5safapmvas7qb93hzql55p-syslog-ng-3.17.2-man
checking for references to /build in /nix/store/asyg0ara3g5safapmvas7qb93hzql55p-syslog-ng-3.17.2-man...
/nix/store/3bamgwwfd7f9lhxrgvjwqzj3rhs8pwjj-syslog-ng-3.17.2
```
