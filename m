From: "ryantrinkle" <ryantrinkle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Separate derivation for haskell tests?
Date: Wed, 19 Aug 2015 21:23:49 +0000
Message-ID: <9281.c132790230@nixpkgs.nixlore.dev>
In-Reply-To: <9281@nixpkgs.nixlore.dev>
References: <9281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9281#issuecomment-132790230
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti That would work for development, although it would mean that I'd need to do a _full_ rebuild when transitioning from development to production, whereas the .checked attribute I was envisioning would simply run all the tests that hadn't been run yet.
