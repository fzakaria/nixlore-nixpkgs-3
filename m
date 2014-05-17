From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix mkpasswd: use the git repository
Date: Sat, 17 May 2014 05:10:28 +0000
Message-ID: <2673.c43397974@nixpkgs.nixlore.dev>
In-Reply-To: <2673@nixpkgs.nixlore.dev>
References: <2673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2673#issuecomment-43397974
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @CMCDragonkai: 5.1.2 doesn't work? Maybe we could tell the debian maintainers about this problem?

I was mistaken; the problem I was experiencing is detailed in #2675. It _should_ be safe to try bumping this up to v5.1.2. However, I'd rather not do that just yet, in case there are any unforeseen problems with the latest version. Instead, I'd rather fix the immediate problem of being unable to install NixOS due to the whois maintainer occasionally removing the sources from the FTP site (note that there are only a couple versions listed on the FTP site, while there are 92 revisions listed on GitHub...).
