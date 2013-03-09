From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphviz: fix vimdot program
Date: Sat, 09 Mar 2013 22:51:19 +0000
Message-ID: <366.c14672419@nixpkgs.nixlore.dev>
In-Reply-To: <366@nixpkgs.nixlore.dev>
References: <366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366#issuecomment-14672419
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know why "which" is popular. But for a long time I didn't know there was other commands having the same behaviour (because "which" is "everywhere"!). On NixOS I learned that "which" is an alias for "type -P". Although "type" is POSIX, I'm unsure of the -P flag. A quick search and this came up

http://stackoverflow.com/questions/762631/find-out-if-a-command-exists-on-posix-system

so I went with the accepted answer, which is the "command -v" solution.
