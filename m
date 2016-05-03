From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Popcorn Time is missing runtime dependencies
Date: Tue, 03 May 2016 21:00:14 +0000
Message-ID: <15120.c216663066@nixpkgs.nixlore.dev>
In-Reply-To: <15120@nixpkgs.nixlore.dev>
References: <15120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15120#issuecomment-216663066
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It isn't really broken though. It builds, it runs, etc. It's just a matter of choosing the right fork of PopcornTime. There are 3 of them, I recently switched to PopcornTime CE, as it seemed more up to date at the time. Both PopcornTime CE and PopcornTime Official now both seem questionable forks.

Butter indeed seems like the right way to go, but it doesn't have any stable releases yet.

Until Butter doesn't have a stable release, removing the PopcornTime package is probably the right thing to do, even though it'll be inconvenient and will probably confuse existing users.
