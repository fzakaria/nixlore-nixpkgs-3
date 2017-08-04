From: "mitchty" <mitchty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build libgcrypt on osx 10.12 (probably others) due to -O2 passed in via libtool
Date: Fri, 04 Aug 2017 14:57:26 +0000
Message-ID: <27906.c320270645@nixpkgs.nixlore.dev>
In-Reply-To: <27906@nixpkgs.nixlore.dev>
References: <27906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27906#issuecomment-320270645
X-GitHub-Login: mitchty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm probably but gcc doesn't always run/build on OSX. And if someone tried building things with clang on other platforms it presumably would trigger there as well. Perhaps a predicate of if not gcc disable hardening?
