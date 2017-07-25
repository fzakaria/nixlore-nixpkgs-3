From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] faker: 0.0.4 -> 0.7.17 (and related changes)
Date: Tue, 25 Jul 2017 21:59:32 +0000
Message-ID: <27106.c317885498@nixpkgs.nixlore.dev>
In-Reply-To: <27106@nixpkgs.nixlore.dev>
References: <27106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27106#issuecomment-317885498
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased again and fixed the build of `sqlobject` by updating `FormEncode`. Putting out fires... 🤕 🔥

There are still some errors in the `nox-review`:
 * `neutron`: This package is broken and marked as broken, `nox` doesn't skip broken packages 
 * `cli53`: This package is broken but not marked. For now, I'm ignoring it
 * `ryu`: marked as broken
 * maybe more, I'm still working
