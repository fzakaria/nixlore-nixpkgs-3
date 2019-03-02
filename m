From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qgis: 2.18.28 -> 3.4.5
Date: Sat, 02 Mar 2019 20:10:15 +0000
Message-ID: <56486.c468955879@nixpkgs.nixlore.dev>
In-Reply-To: <56486@nixpkgs.nixlore.dev>
References: <56486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56486#issuecomment-468955879
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I have pushed a rebased, fixed and working version of the PR.

For the moment, I have disabled the dependency on `grass` because 1) it is broken (because of wxPython) and 2) it still uses python2  and we should be updated to use python3. I’ll try to work on that when I have time for it.

@das-g I am experiencing the same thing, it is, as far as I know, related to qt5 (qt-2.18 was Qt4 based).
