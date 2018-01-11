From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC on ARM platforms
Date: Thu, 11 Jan 2018 11:48:15 +0000
Message-ID: <33353.c356911606@nixpkgs.nixlore.dev>
In-Reply-To: <33353@nixpkgs.nixlore.dev>
References: <33353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33353#issuecomment-356911606
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How would you feel about making ghc802 the default on `armv7l-linux`?

I see your point, of course. At the same time, it's bound to be confusing for users if `haskellPackages` refers to a different major release of the compiler (and a different library ecosystem) on two different architectures. Personally, I wouldn't do it. If you feel it's the right choice, then I won't object either, though.
