From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syslogng: 3.14.1 -> 3.15.1
Date: Mon, 07 May 2018 04:30:06 +0000
Message-ID: <40062.c386954524@nixpkgs.nixlore.dev>
In-Reply-To: <40062@nixpkgs.nixlore.dev>
References: <40062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40062#issuecomment-386954524
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40062&attempt_id=fe266fe6-c4cd-4b16-9f17-6f066918be23)

Attempted: syslogng

Partial log (click to expand)
```
/nix/store/jss82hkfqwcw49f3h0pjyygj2264pxg4-syslog-ng-3.15.1/sbin/syslog-ng-debun: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
/nix/store/jss82hkfqwcw49f3h0pjyygj2264pxg4-syslog-ng-3.15.1/bin/update-patterndb: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/jss82hkfqwcw49f3h0pjyygj2264pxg4-syslog-ng-3.15.1...
moving /nix/store/jss82hkfqwcw49f3h0pjyygj2264pxg4-syslog-ng-3.15.1/sbin/* to /nix/store/jss82hkfqwcw49f3h0pjyygj2264pxg4-syslog-ng-3.15.1/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/aj48zvk4mg4q5sb138bsyip3621q7md2-syslog-ng-3.15.1-man
gzipping man pages under /nix/store/aj48zvk4mg4q5sb138bsyip3621q7md2-syslog-ng-3.15.1-man/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/aj48zvk4mg4q5sb138bsyip3621q7md2-syslog-ng-3.15.1-man
checking for references to /build in /nix/store/aj48zvk4mg4q5sb138bsyip3621q7md2-syslog-ng-3.15.1-man...
/nix/store/jss82hkfqwcw49f3h0pjyygj2264pxg4-syslog-ng-3.15.1
```
