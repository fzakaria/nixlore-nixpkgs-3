From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msmtp: 1.6.6 -> 1.6.8
Date: Tue, 14 Aug 2018 19:35:27 +0000
Message-ID: <45036.c412989972@nixpkgs.nixlore.dev>
In-Reply-To: <45036@nixpkgs.nixlore.dev>
References: <45036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45036#issuecomment-412989972
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45036&attempt_id=886f47d9-7b16-4ea1-9b76-5629f2e6664d)

Attempted: msmtp

Partial log (click to expand)
```
/nix/store/wi8zpkvyq32f0jsf10xnb73xf7pkjz2p-msmtp-1.6.8/share/doc/msmtp/scripts/set_sendmail/set_sendmail.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
/nix/store/wi8zpkvyq32f0jsf10xnb73xf7pkjz2p-msmtp-1.6.8/share/doc/msmtp/scripts/msmtpq/msmtp-queue: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
/nix/store/wi8zpkvyq32f0jsf10xnb73xf7pkjz2p-msmtp-1.6.8/share/doc/msmtp/scripts/msmtpq/msmtpq: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
/nix/store/wi8zpkvyq32f0jsf10xnb73xf7pkjz2p-msmtp-1.6.8/share/doc/msmtp/scripts/msmtpqueue/msmtp-runqueue.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
/nix/store/wi8zpkvyq32f0jsf10xnb73xf7pkjz2p-msmtp-1.6.8/share/doc/msmtp/scripts/msmtpqueue/msmtp-enqueue.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
/nix/store/wi8zpkvyq32f0jsf10xnb73xf7pkjz2p-msmtp-1.6.8/share/doc/msmtp/scripts/msmtpqueue/msmtp-listqueue.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
/nix/store/wi8zpkvyq32f0jsf10xnb73xf7pkjz2p-msmtp-1.6.8/bin/msmtp-queue: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
/nix/store/wi8zpkvyq32f0jsf10xnb73xf7pkjz2p-msmtp-1.6.8/bin/msmtpq: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/wi8zpkvyq32f0jsf10xnb73xf7pkjz2p-msmtp-1.6.8...
/nix/store/wi8zpkvyq32f0jsf10xnb73xf7pkjz2p-msmtp-1.6.8
```
