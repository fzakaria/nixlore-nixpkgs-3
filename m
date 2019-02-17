From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Behavior of broken Sage package is confusing.
Date: Sun, 17 Feb 2019 09:40:39 +0000
Message-ID: <55648.c464434773@nixpkgs.nixlore.dev>
In-Reply-To: <55648@nixpkgs.nixlore.dev>
References: <55648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55648#issuecomment-464434773
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But the main point of the testsuite is to detect regressions caused by changes to other packages. Sage is heavily relying on a lot of packages in the math ecosystem. Just having me run the test before updates is of little use.

I think ~1h (https://hydra.nixos.org/build/88795195#tabs-buildsteps) of time is entirely reasonable.
