From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-openid: init at 2.2.5
Date: Wed, 18 Apr 2018 19:30:12 +0000
Message-ID: <38788.c382502442@nixpkgs.nixlore.dev>
In-Reply-To: <38788@nixpkgs.nixlore.dev>
References: <38788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38788#issuecomment-382502442
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hope «more than one» was about the Sage undertaking as a whole. This PR is just about one of the thousand paper cuts about building Sage (even if the build works somehow).

Sage is not moving fast about doing something about unmaintained but still working dependencies, and I support lack of hurry in this respect. I mean, there should be some incentive to use code that has a chance to work for more than three months after release. I hope that if a dependency becomes actually hard to build after some transitive dependency update, Sage will have either a patch or a way to do without this dependency faster than if the dependency works and there is no reason to expect it to break.
