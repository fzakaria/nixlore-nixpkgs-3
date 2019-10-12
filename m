From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vixie crontab(5) man page does not mention @reboot
Date: Sat, 12 Oct 2019 22:12:49 +0000
Message-ID: <70906.c541365620@nixpkgs.nixlore.dev>
In-Reply-To: <70906@nixpkgs.nixlore.dev>
References: <70906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70906#issuecomment-541365620
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another upstream "bug". Generally we don't like to fix upstream bugs in the nixpkgs repo... but we're not going to see another release of `cron` so I guess we have to do something.

Taking a quick peak at Debian it seems they have ~~modified the man pages themselves. I suppose we could just grab their man pages and ship that.~~ heavily modified the man pages themselves, so I wouldn't want to just replace upstream man pages with theirs...
