From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh: can't trap signal by name
Date: Sat, 02 Feb 2019 10:20:26 +0000
Message-ID: <37798.c459953571@nixpkgs.nixlore.dev>
In-Reply-To: <37798@nixpkgs.nixlore.dev>
References: <37798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37798#issuecomment-459953571
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be fixed with 18.09 (and unstable). `trap 'echo FOO' INT` executes without errors and the output of `kill -l` seems to be fine as well 

    HUP INT QUIT ILL TRAP ABRT BUS FPE KILL USR1 SEGV USR2 PIPE ALRM TERM STKFLT CHLD CONT STOP TSTP TTIN TTOU URG XCPU XFSZ VTALRM PROF WINCH POLL PWR SYS
