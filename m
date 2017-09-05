From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.py3status: 3.0 -> 3.5
Date: Tue, 05 Sep 2017 16:21:03 +0000
Message-ID: <26965.c327228251@nixpkgs.nixlore.dev>
In-Reply-To: <26965@nixpkgs.nixlore.dev>
References: <26965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26965#issuecomment-327228251
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for not getting back to you, exams and stuff...

I actually disabled tests to make this work on Python 3, but I think I'll need to work on this again to also call the python3 version in all-packages.nix.
Then, I'll also try to run the tests in python3 (I think they are simply not run when using version 2), but because of all the modules used by some component of py3status, I don't think I will have much luck. NixOS and dynamic loading of dependencies just don't go together.
