From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl: fixing nc for version>=2.9
Date: Tue, 10 Sep 2019 16:14:21 +0000
Message-ID: <68387.c530010970@nixpkgs.nixlore.dev>
In-Reply-To: <68387@nixpkgs.nixlore.dev>
References: <68387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68387#issuecomment-530010970
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/libressl-portable/openbsd/commit/fae92419e1f94da0022d259c0ed580e203d0a7de

https://github.com/libressl-portable/portable/issues/160 and https://github.com/libressl-portable/portable/commit/1988b8f65e4bfa2c9fb1fa13316f3c22ec59d298 and https://github.com/libressl-portable/portable/blob/master/apps/nc/CMakeLists.txt

These all provide some clues. It would be nice to put the puzzle pieces together and see if there's actually some other behavior to fix, here.
