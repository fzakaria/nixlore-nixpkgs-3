From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlang: init at 0.1.16
Date: Tue, 25 Jun 2019 21:44:17 +0000
Message-ID: <63738.c505634369@nixpkgs.nixlore.dev>
In-Reply-To: <63738@nixpkgs.nixlore.dev>
References: <63738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63738#issuecomment-505634369
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Get this problem with the bootstrapped V compiler, tested locally and it doesn't happen, will make issue both here and on the V repo, not sure which is at fault.
```
Looks like you are running V for the first time.
Setting VROOT to "/build/source".
time__ticks
0
pass=2 fn=`time__ticks`
panic: time_lin.v:9
undefined: `double`
```
