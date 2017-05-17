From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nikola: init at 7.8.4
Date: Wed, 17 May 2017 20:11:33 +0000
Message-ID: <25849.c302217858@nixpkgs.nixlore.dev>
In-Reply-To: <25849@nixpkgs.nixlore.dev>
References: <25849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25849#issuecomment-302217858
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that Nikola uses `doit` as a Python library, that is, it imports lots of stuff from it. So perhaps `doit` should be moved to Python modules? And then, Python 2 support could perhaps be gained by using different versions of `doit` for different Python versions within the `doit` nix definition.
