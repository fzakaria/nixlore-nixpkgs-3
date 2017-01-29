From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dropbox: use `paxmark m` to fix Dropbox when grsecurity enabled
Date: Sun, 29 Jan 2017 02:34:40 +0000
Message-ID: <22245.c275889551@nixpkgs.nixlore.dev>
In-Reply-To: <22245@nixpkgs.nixlore.dev>
References: <22245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22245#issuecomment-275889551
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build works on non-grsecurity enabled kernel, and running Dropbox works when grsecurity is enabled. Thanks again @ttuegel!
