From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libxml2 and libxslt: build against python3 by default
Date: Wed, 30 Oct 2019 23:37:00 +0000
Message-ID: <63174.c548156513@nixpkgs.nixlore.dev>
In-Reply-To: <63174@nixpkgs.nixlore.dev>
References: <63174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63174#issuecomment-548156513
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, distro's have this patch from fedora 
* https://git.archlinux.org/svntogit/packages.git/tree/trunk/itstool-2.0.5-fix-crash-wrong-encoding.patch?h=packages/itstool

to fix the crash. Maybe it has been committed in a newer version.
