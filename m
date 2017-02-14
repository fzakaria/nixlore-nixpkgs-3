From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypandoc: 1.2.0 -> 1.3.3
Date: Tue, 14 Feb 2017 13:51:57 +0000
Message-ID: <22782.c279712029@nixpkgs.nixlore.dev>
In-Reply-To: <22782@nixpkgs.nixlore.dev>
References: <22782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22782#issuecomment-279712029
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know what failure you refer to. What is `./tests.py`? You enter a shell with the specified packages on your `PATH`. Is `tests.py` a copy of the test suite that you have locally?

The only issue that is left that I see is fixing the tests for Python 3. You likely need to add `pkgs.glibcLocales` and set `LC_ALL = "en_US.UTF-8";`
