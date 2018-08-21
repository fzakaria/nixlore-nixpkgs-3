From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gf2x: disable hardware-specific code
Date: Tue, 21 Aug 2018 10:31:00 +0000
Message-ID: <45299.c414628746@nixpkgs.nixlore.dev>
In-Reply-To: <45299@nixpkgs.nixlore.dev>
References: <45299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45299#issuecomment-414628746
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thats really weird, no idea what other stdenv change might cause this. [Apparently](https://gforge.inria.fr/tracker/index.php?func=detail&aid=16566&group_id=1874&atid=6982) there also is a --disable-sse2 flag, you might try adding  that one too.
