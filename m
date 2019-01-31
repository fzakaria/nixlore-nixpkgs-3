From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] oldschool-runescape: init package
Date: Thu, 31 Jan 2019 10:38:02 +0000
Message-ID: <54985.c459297251@nixpkgs.nixlore.dev>
In-Reply-To: <54985@nixpkgs.nixlore.dev>
References: <54985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54985#issuecomment-459297251
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, yeah I think I should find some clarification on what is and isn't good to redistribute. I think I came across their open source client before, would this be it?

https://github.com/rsu-client/rsu-client

I actually have a nix script that packages it and it mostly works, but the issue I was having is that I couldn't get RS3 to work and felt a bit weird about pushing something that only worked with 1 of the 2 games offered.

From what I understand, Old School Runescape is autoupdated by the appletviewer on launch and the appletviewer we're packaging here isn't updated too much itself, but one of the features I'm seeing of rsu-client here is that it has a script to automatically update to the newest appletviewer, in case Jagex chooses to update that as well. This makes me think that there's a decent possibility this could happen in the future, so I'll look into this a bit more..
