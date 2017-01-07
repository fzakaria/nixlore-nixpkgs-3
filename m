From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Binaries are not stripped
Date: Sat, 07 Jan 2017 02:39:39 +0000
Message-ID: <21667.c271057208@nixpkgs.nixlore.dev>
In-Reply-To: <21667@nixpkgs.nixlore.dev>
References: <21667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21667#issuecomment-271057208
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should have looked at the source first....

Maybe @peti remembers why the "strip all" commit was reverted?

Offhand it seems like running ```--strip-all``` on ```bin``` and ```sbin``` should be safe, but I'll try it out and report back.
