From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Legacy nvidia driver 340 fails to compile with recent linux kernel 5.4
Date: Sun, 29 Mar 2020 11:37:30 +0000
Message-ID: <83492.c605622715@nixpkgs.nixlore.dev>
In-Reply-To: <83492@nixpkgs.nixlore.dev>
References: <83492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83492#issuecomment-605622715
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You're switching to 20.03 and not 18.03, I believe.

That's correct, I edited my answer.

> It also sounds independent of the original topic.

Not necessarily. If the maintainer would update the nvidia driver to version 430.108 and it is not working during running the operating system, I think, this information is helpful.

But in general, maybe you are right and it is a deeper problem. I try to gather some logs on the working system and non working system and compare them.
