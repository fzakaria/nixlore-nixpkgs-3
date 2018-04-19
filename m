From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: teamviewer is out of date
Date: Thu, 19 Apr 2018 09:34:02 +0000
Message-ID: <39070.c382672669@nixpkgs.nixlore.dev>
In-Reply-To: <39070@nixpkgs.nixlore.dev>
References: <39070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39070#issuecomment-382672669
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to do a quick version bump but it's not that simple. Looks like they made major changes in TeamViewer 13, including migration from qt4 to qt5 and some internal refactoring. Couldn't get it to build in the time I was willing to spend.
