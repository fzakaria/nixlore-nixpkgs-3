From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phoronix-test-suite: add tests
Date: Fri, 06 Dec 2019 23:28:12 +0000
Message-ID: <75117.r328497385@nixpkgs.nixlore.dev>
In-Reply-To: <75117@nixpkgs.nixlore.dev>
References: <75117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75117#pullrequestreview-328497385
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest, I do not see much value in these trivial execution tests. I would say that the application builds but does not execute after update is pretty small. And the reviewer still needs to at least run the program and try some action so it will be already covered by this.

Even a trivial actions would be enough for this approach to be worth in my eyes (e.g. testing that calculator returns 4 for 2+2). But perhaps this is a rather hard program to test, as it probably relies on real hardware.
