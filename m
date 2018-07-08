From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xapian: 1.4.5 -> 1.4.7
Date: Sun, 08 Jul 2018 00:35:17 +0000
Message-ID: <42940.c403252432@nixpkgs.nixlore.dev>
In-Reply-To: <42940@nixpkgs.nixlore.dev>
References: <42940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42940#issuecomment-403252432
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried to build a couple dependent packages locally:
- Succeeded: recoll, mu, kalarm
- Failed: notmuch (and lots of packages depending on notmuch such as neomutt, afew, gmailieer)

notmuch fails because of 3/989 tests failing. Logs are here: https://gist.github.com/bae959a39924a14264b2a8407715bc6d

Ping @chaoflow @flokli @garbas @the-kenny
