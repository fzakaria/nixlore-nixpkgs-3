From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh: can't trap signal by name
Date: Mon, 26 Mar 2018 21:17:41 +0000
Message-ID: <37798.c376314858@nixpkgs.nixlore.dev>
In-Reply-To: <37798@nixpkgs.nixlore.dev>
References: <37798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37798#issuecomment-376314858
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Few observations:

* Seems to work fine in musl. Note sure what that implies but seemed curious.
* `kill -l` for working zsh shows only symbol names, for our zsh it lists: `1 2 3 4 5 6 BUS 8 9 USR1 11 USR2 13 14 15 STKFLT CHLD CONT STOP TSTP 21 22 URG 24 25 26 27 28 POLL PWR SYS`.


* I an reproduce on 18.03.  I think it works properly on staging? Hard to say for sure-- I'm travelling so my internet is a bit wonky so I'm less able to be thorough about this :).
