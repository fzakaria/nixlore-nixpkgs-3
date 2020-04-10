From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLazyBinaries: init build support helper
Date: Fri, 10 Apr 2020 19:20:10 +0000
Message-ID: <71951.c612179917@nixpkgs.nixlore.dev>
In-Reply-To: <71951@nixpkgs.nixlore.dev>
References: <71951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71951#issuecomment-612179917
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm closing this PR, since I don't want to work on it any more.

The main problem with this is, that I want to protect lazy binaries from gc, until they have been updated. At this point, I'm basically reimplementing nix-env, and I think I'm better served by automating that.

Therefore I'm dropping this patch from my queue.
