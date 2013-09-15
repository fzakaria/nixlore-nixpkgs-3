From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: More purity in native stdenvs?
Date: Sun, 15 Sep 2013 10:54:02 +0000
Message-ID: <874.c24469323@nixpkgs.nixlore.dev>
In-Reply-To: <874@nixpkgs.nixlore.dev>
References: <874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/874#issuecomment-24469323
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect that on darwin/freebsd it would be enough to take the generic non-native stdenv, only with native libc. That should be easy to try, but I don't have a clue if there is some other part which needs to be native on those platforms.
