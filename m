From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msmtp: support passwordeval without final '\n'
Date: Tue, 21 Aug 2018 19:54:03 +0000
Message-ID: <45438.c414800571@nixpkgs.nixlore.dev>
In-Reply-To: <45438@nixpkgs.nixlore.dev>
References: <45438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45438#issuecomment-414800571
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45438&attempt_id=24544193-edaa-45e5-82dd-6f683cdd476d)

Attempted: msmtp

Partial log (click to expand)
```
/nix/store/m1z0giv396g4yp49wvayvkh39das3cgg-msmtp-1.6.8/bin/msmtpq: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/bash"
/nix/store/m1z0giv396g4yp49wvayvkh39das3cgg-msmtp-1.6.8/bin/msmtp-queue: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/bash"
/nix/store/m1z0giv396g4yp49wvayvkh39das3cgg-msmtp-1.6.8/share/doc/msmtp/scripts/msmtpq/msmtpq: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/bash"
/nix/store/m1z0giv396g4yp49wvayvkh39das3cgg-msmtp-1.6.8/share/doc/msmtp/scripts/msmtpq/msmtp-queue: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/bash"
/nix/store/m1z0giv396g4yp49wvayvkh39das3cgg-msmtp-1.6.8/share/doc/msmtp/scripts/msmtpqueue/msmtp-listqueue.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/bash"
/nix/store/m1z0giv396g4yp49wvayvkh39das3cgg-msmtp-1.6.8/share/doc/msmtp/scripts/msmtpqueue/msmtp-enqueue.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/bash"
/nix/store/m1z0giv396g4yp49wvayvkh39das3cgg-msmtp-1.6.8/share/doc/msmtp/scripts/msmtpqueue/msmtp-runqueue.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/bash"
/nix/store/m1z0giv396g4yp49wvayvkh39das3cgg-msmtp-1.6.8/share/doc/msmtp/scripts/set_sendmail/set_sendmail.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/6v88ick1cxnn5g91m8qrrqww0lrlr27x-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/m1z0giv396g4yp49wvayvkh39das3cgg-msmtp-1.6.8...
/nix/store/m1z0giv396g4yp49wvayvkh39das3cgg-msmtp-1.6.8
```
