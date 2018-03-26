From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udisks2: 2.1.6 -> 2.1.8, extend workaround to include musl
Date: Mon, 26 Mar 2018 19:59:04 +0000
Message-ID: <37810.c376292324@nixpkgs.nixlore.dev>
In-Reply-To: <37810@nixpkgs.nixlore.dev>
References: <37810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37810#issuecomment-376292324
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That aside, do you have a link to an upstream issue/pull request about musl support in udisks2?

I do not, sorry.  I just notice that it, like many projects, are more musl-compat in newer versions :).

Not sure re:2.7.6, still whack-a-mole fixing all the FS-related utilities that it needs (mostly applying upstream fixes so far, happily) so can't say but hopefully it works since this version does.
