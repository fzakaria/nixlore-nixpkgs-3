From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive.combine: Allow specification of dependencies
Date: Thu, 07 Mar 2019 22:53:34 +0000
Message-ID: <56840.c470732782@nixpkgs.nixlore.dev>
In-Reply-To: <56840@nixpkgs.nixlore.dev>
References: <56840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56840#issuecomment-470732782
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In texlive the user has to install dependencies of individual packages manually  unless they use one of the predefined schemes.

I see no practical way to add this feature until texlive provides full dependency information for each package in an easily parseable way. And even then I'm not quite sure it would be worth the effort.

So I propose to close this issue as "won't fix".
