From: "shajra" <shajra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: chrome remote desktop
Date: Sun, 16 Jul 2023 00:09:48 +0000
Message-ID: <34084.c1636923663@nixpkgs.nixlore.dev>
In-Reply-To: <34084@nixpkgs.nixlore.dev>
References: <34084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34084#issuecomment-1636923663
X-GitHub-Login: shajra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sepiabrown it seems like you were driving most of this work a year and a half ago.  Curious, have you been using `chrome-remote-desktop` on NixOS since then?  Curious how much work you think might be remaining.

I've gotten `xrdp` working pretty well.  But I think `chrome-remote-desktop` might be the better experience by a little.  For instance, I couldn't get MacOS/Linux clipboard redirection working with `xrdp`.  But that seemed to work well with `chrome-remote-desktop` when I tried it against an Ubuntu machine.

I might be in over my head, but I thought I'd ask how I might help.
