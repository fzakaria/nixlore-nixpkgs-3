From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv can't find socket.url
Date: Sat, 05 Apr 2014 22:24:42 +0000
Message-ID: <1949.c39652789@nixpkgs.nixlore.dev>
In-Reply-To: <1949@nixpkgs.nixlore.dev>
References: <1949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1949#issuecomment-39652789
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, no idea at all - in fact, a (not so) long time ago I tried to investigate the libquvi issue - the waf script didn't detect it from the first time!
In fact, waf is not detecting a bunch of things, as the TODO lines at the end are documenting.

Anyway: now, the problem is in a Lua library (lua-sockets)? In fact it is not even present on that description.

Maybe a little patch adding that dependency will do the job. I will test it when I finish to reinstall my system.
