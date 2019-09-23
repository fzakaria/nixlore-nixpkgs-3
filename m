From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apr: 1.6.5 -> 1.7.0
Date: Mon, 23 Sep 2019 12:53:03 +0000
Message-ID: <59440.c534085158@nixpkgs.nixlore.dev>
In-Reply-To: <59440@nixpkgs.nixlore.dev>
References: <59440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59440#issuecomment-534085158
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't a big fan of the build failures this causes...
```
8 package failed to build:
gitAndTools.gitFull gitAndTools.gitSVN gitAndTools.svn2git gnome3.gnome-user-share muse perl528Packages.SVNSimple perl530Packages.SVNSimple subversionClient
```
