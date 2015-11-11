From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Idris won't find libgmp when linking compiled binaries
Date: Wed, 11 Nov 2015 19:00:36 +0000
Message-ID: <10450.c155877926@nixpkgs.nixlore.dev>
In-Reply-To: <10450@nixpkgs.nixlore.dev>
References: <10450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10450#issuecomment-155877926
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Idris also won't find a gcc if i do not install it explicitly.

That seems okay to me. Idris doesn't want to hard-code the path of the compiler so that any C compiler can be used, which is reasonable.

> Is it worth to close this issue now or wait for 0.9.20?

0.9.20 is already in Nixpkgs `master`. It just hasn't hit the `unstable` channel yet. Personally, I'm fine with leaving the issue open until we've confirmed that the new version really improves matters.
