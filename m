From: "fkz" <fkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kde5 konsole terminal isn't working: displaying hundreds of tiny unreadable lines
Date: Wed, 30 Mar 2016 12:42:47 +0000
Message-ID: <13519.c203414243@nixpkgs.nixlore.dev>
In-Reply-To: <13519@nixpkgs.nixlore.dev>
References: <13519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13519#issuecomment-203414243
X-GitHub-Login: fkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've checked this with a fresh user account now, and there the issue isn't happening. So it has to be something with my config which might indicate that it's an upstream bug (or possibly misconfiguration on my part, but I haven't found any suspicious setting yet). The terminal plugin (e. g. for kate) has the same issue (this is the most annoying part for me).

I'm not using a HiDPI

@FRidh Maybe you have the same issue, because the lines are so tiny, you don't really see them. For me, only the cursor is shown as a one-pixel white dot and everything else is black (some other characters occasionally produce a white dot, too) so when typing I can see it moving from time to time. Also selecting by the mouse does show white areas. CPU usage is pretty high at the start of the program, selecting is also very slow/cpu-intensitive (probably because of the many selected characters).
