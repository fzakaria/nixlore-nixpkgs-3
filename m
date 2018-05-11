From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncurses: file removed from server
Date: Fri, 11 May 2018 14:18:57 +0000
Message-ID: <35264.c388377587@nixpkgs.nixlore.dev>
In-Reply-To: <35264@nixpkgs.nixlore.dev>
References: <35264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35264#issuecomment-388377587
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just encountered the issue again. The Alpine host seems to be down now as well.

I saw there is a mirror on GitHub, and found a commit corresponding to this version
https://github.com/mirror/ncurses/commit/8d3ea9021573747ecd129228ba7782a03243f62c

The tarball of the following link however has a different hash
https://github.com/mirror/ncurses/archive/8d3ea9021573747ecd129228ba7782a03243f62c.tar.gz

Even so, if this issue persists I think we should use this mirror instead and take the mass-rebuild for granted.
