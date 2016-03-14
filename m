From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] samba: 4.3.1 -> 4.3.6 for CVE-2015-7560 CVE-2016-0771
Date: Mon, 14 Mar 2016 15:00:18 +0000
Message-ID: <13919.c196353201@nixpkgs.nixlore.dev>
In-Reply-To: <13919@nixpkgs.nixlore.dev>
References: <13919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13919#issuecomment-196353201
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

g-wrap pushed a new version a couple days after we updated our sha256 (back in july??) kmicu on irc verified the gpg signature matched so updated.

Now stardict is failing to build, because they deleted 3.0.3 from upstream. Marked as broken, and ping @qknight who is the maintainer.
