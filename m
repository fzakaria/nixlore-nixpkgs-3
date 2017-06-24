From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Sat, 24 Jun 2017 10:16:46 +0000
Message-ID: <26805.c310830004@nixpkgs.nixlore.dev>
In-Reply-To: <26805@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#issuecomment-310830004
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit message in "stdenv: Fix handling of dependencies and hooks" says

* "... crops up more that one might think it old commonly used C libraries". I think you mean "in", not "it".
* "... pick up any libraries for *it's* target platform". it's -> its.

I think it'd be nice if the documentation in the commit message was added to "pkgs/stdenv/generic/setup.sh".
