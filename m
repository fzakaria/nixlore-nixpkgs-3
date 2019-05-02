From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Fix Cassandra, improve config and tests
Date: Thu, 02 May 2019 03:30:10 +0000
Message-ID: <59179.c488542571@nixpkgs.nixlore.dev>
In-Reply-To: <59179@nixpkgs.nixlore.dev>
References: <59179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59179#issuecomment-488542571
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jpyen & @fuzzy-id as people with cassandra knowledge do you both approve the changes in this PR? Does everything seem reasonable in the changes? How about the test? Does the nixos test have good coverage? If you can provide in depth review it would be greatly appreciated.

@JohnAZoidberg looking over your (currently) 17 commits the only thing that jumps out is the massive number of options this module has. [RFC0042](https://github.com/NixOS/rfcs/pull/42) hasn't been accepted yet, and the reasoning you have for going this route seemed reasonable so the number of options can't really be held against you.

If the tests succeed, we get some reviews by people with cassandra knowledge, and no one else has any arguments against then I think we can merge this. This PR has sat for 24 days already with master being broken so hopefully we can wrap this up in the next few days. Thanks for all your hard work on nixpkgs lately :+1:
