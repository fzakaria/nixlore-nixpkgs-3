From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Review PR in travis with nox-review
Date: Sun, 21 Sep 2014 20:31:17 +0000
Message-ID: <4195.c56311641@nixpkgs.nixlore.dev>
In-Reply-To: <4195@nixpkgs.nixlore.dev>
References: <4195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4195#issuecomment-56311641
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to the docs (http://docs.travis-ci.com/user/build-timeouts/) the timeout occurs when there's no output, so that might not be a problem. Only time will tell, though.

Of course, this is a job for hydra, but until we can get a horde of build machines, it'll be a nice addition.
