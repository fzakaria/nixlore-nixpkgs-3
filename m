From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.praw does not build on nixos-unstable
Date: Tue, 11 Dec 2018 08:24:48 +0000
Message-ID: <51810.c446113151@nixpkgs.nixlore.dev>
In-Reply-To: <51810@nixpkgs.nixlore.dev>
References: <51810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51810#issuecomment-446113151
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It had no effect because the tests of the testfixtures package are failing, not of the praw package.
