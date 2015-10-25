From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python packages updates: thumbor, statsd, ...
Date: Sun, 25 Oct 2015 08:46:55 +0000
Message-ID: <10596.c150900887@nixpkgs.nixlore.dev>
In-Reply-To: <10596@nixpkgs.nixlore.dev>
References: <10596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10596#issuecomment-150900887
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:cake:  One nitpick: I'd prefer we disable failing tests instead of the whole testsuite, since tests are the single source of truth in Python.
