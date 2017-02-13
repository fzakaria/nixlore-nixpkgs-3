From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell package servant doesn't compile on darwin due to python2.7-future
Date: Mon, 13 Feb 2017 20:33:27 +0000
Message-ID: <22590.c279513511@nixpkgs.nixlore.dev>
In-Reply-To: <22590@nixpkgs.nixlore.dev>
References: <22590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22590#issuecomment-279513511
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried just removing that linux restriction for `python2.7-future`?
Maybe it builds just fine.
