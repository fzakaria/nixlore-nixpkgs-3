From: "aske" <aske@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.uniemoji: init at 2016-09-20
Date: Wed, 21 Sep 2016 16:46:52 +0000
Message-ID: <18815.c248671975@nixpkgs.nixlore.dev>
In-Reply-To: <18815@nixpkgs.nixlore.dev>
References: <18815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18815#issuecomment-248671975
X-GitHub-Login: aske
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a few bugs in 0.5.0, a lot more hardcoded paths, so it adds even more `sed`ing (which needs to be removed with new release) and one datafile is missing.
I've also asked the author to release a new version, so it may appear soon (I'll update the package then).
