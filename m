From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: insanity: polkit depends on spidermonkey
Date: Tue, 10 Sep 2019 17:21:10 +0000
Message-ID: <8989.c530037148@nixpkgs.nixlore.dev>
In-Reply-To: <8989@nixpkgs.nixlore.dev>
References: <8989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8989#issuecomment-530037148
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Spidermonkey has gotten bigger and bigger over the years (26M now). I found this thread on removing it from polkit:

https://forums.gentoo.org/viewtopic-t-1092476-start-0.html

Might be worth investigating if we ever want a very minimal NixOS.
