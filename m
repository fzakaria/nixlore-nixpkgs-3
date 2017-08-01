From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openmw-tes3mp: init at 0.6.0
Date: Tue, 01 Aug 2017 10:57:28 +0000
Message-ID: <27646.c319338419@nixpkgs.nixlore.dev>
In-Reply-To: <27646@nixpkgs.nixlore.dev>
References: <27646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27646#issuecomment-319338419
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gnidorah The problem is that with `leaveDotGit` hashes change constantly (i.e. to build the game one needs to override the hash in nixpkgs to a different one -- each time). That's worse than just being nondeterministic ;_; What do we need `.git` left for?

Anyway thank you for the update; I'll test it shortly!
