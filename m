From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundler-head: fix sha256
Date: Wed, 18 Feb 2015 21:05:32 +0000
Message-ID: <6409.c74947682@nixpkgs.nixlore.dev>
In-Reply-To: <6409@nixpkgs.nixlore.dev>
References: <6409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6409#issuecomment-74947682
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be deterministic now (since november). In theory :-)

At least, my (simple) test cases haven't been able to prove that it is non-deterministic.
