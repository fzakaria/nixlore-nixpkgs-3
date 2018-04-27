From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3: add C++ compiler support for distutils
Date: Fri, 27 Apr 2018 21:30:20 +0000
Message-ID: <39576.c385099369@nixpkgs.nixlore.dev>
In-Reply-To: <39576@nixpkgs.nixlore.dev>
References: <39576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39576#issuecomment-385099369
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've verified that ```hasDistutilsCxxPatch``` is needed for tests of ```python3Packages.cython``` to succeed (same as I was previously seeing for ```python2Packages.cython```). Perhaps this was not caught in #27649 since the tests were completely disabled until recently (#37396).
