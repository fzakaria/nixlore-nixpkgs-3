From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] WIP Make boost 156 the default
Date: Tue, 23 Sep 2014 17:26:37 +0000
Message-ID: <4238.c56557216@nixpkgs.nixlore.dev>
In-Reply-To: <4238@nixpkgs.nixlore.dev>
References: <4238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4238#issuecomment-56557216
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Could we add a hydra job for this PR again?

I'm looking into updating the build to follow multi-part package ideas proposed in #4085, so this would probably cause a sizable rebuild.

Otherwise, I'm fairly certain it should only affect a few packages since we've already fixed most of them.
