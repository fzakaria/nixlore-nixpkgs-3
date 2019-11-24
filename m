From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] pynac: switch to python3
Date: Sun, 24 Nov 2019 20:44:50 +0000
Message-ID: <73722.c557926152@nixpkgs.nixlore.dev>
In-Reply-To: <73722@nixpkgs.nixlore.dev>
References: <73722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73722#issuecomment-557926152
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah but it somehow must have been included with python2 right? Otherwise I don't know why I didn't need to specify the dependency before. Or maybe it has something to do with
https://github.com/pynac/pynac/blob/85c43c230e8050a1f71898889a021fec28318502/acinclude.m4#L45
(the only mention of ncurses in pynac). I don't really understand what's going on there, since I'm not really fluent in all the autotools stuff.
