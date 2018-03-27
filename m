From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Cross-platform "unixtools"
Date: Tue, 27 Mar 2018 09:11:36 +0000
Message-ID: <37840.c376453140@nixpkgs.nixlore.dev>
In-Reply-To: <37840@nixpkgs.nixlore.dev>
References: <37840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37840#issuecomment-376453140
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re: warnings: these warnings will also happen for user environment construction, though, which is not desirable. I think that we need to create a stalled RFC (I have no illusions here) to gather enough support to just slowly convert most cases. If the RFC gets little support of gets actually closed, then we know this won't work…

(Note that sometimes it does make sense to use full util-linux for a build, too…)
