From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Beets: fix keyfinder plugin (did not work) and add copyartifacts plugin
Date: Tue, 13 Sep 2016 09:44:47 +0000
Message-ID: <18476.c246630295@nixpkgs.nixlore.dev>
In-Reply-To: <18476@nixpkgs.nixlore.dev>
References: <18476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18476#issuecomment-246630295
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Suggesting that @michalrus should add tests is not the right way to fix this. The beets package maintainers should.

Yes, of course.

> I suggest we check this one manually (I’ve been successfully using this setup for a few days now and it works flawlessly) and then, having well-thought-out tests for the whole app as an example, I’d be more than happy to provide tests for keyfinder and copyartifacts in the same manner.

I’m sorry if I sounded like we need you to provide tests (and a framework for them). I have to admit I’m not even sure how a test suite for a derivation should look.
