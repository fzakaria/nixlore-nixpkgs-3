From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell package pure-zlib is missing test dependencies.
Date: Wed, 21 Mar 2018 17:22:43 +0000
Message-ID: <37499.c375026360@nixpkgs.nixlore.dev>
In-Reply-To: <37499@nixpkgs.nixlore.dev>
References: <37499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37499#issuecomment-375026360
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that the release tarball on Hackage is incomplete, i.e. the required file `test/test-cases/randtest1.z` appears to be missing. This should be reported upstream (https://github.com/GaloisInc/pure-zlib) so that they can release a fixed version.

Ping: @acw
