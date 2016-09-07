From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bundlerEnv should have defaults for gemfile, lockfile and gemset
Date: Wed, 07 Sep 2016 04:24:09 +0000
Message-ID: <18384.c245171296@nixpkgs.nixlore.dev>
In-Reply-To: <18384@nixpkgs.nixlore.dev>
References: <18384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18384#issuecomment-245171296
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a sneaky suspicion things weren't going to be that easy or they would probably already have been done, which is why I opened an issue to ask.

Will `gemfile = ./Gemfile` not work because that would end up being `bundler-env/Gemfile`? What if we pass it as a string `gemfile = "./Gemfile"` - would it then be relative to the actual environment or am I getting that wrong?
