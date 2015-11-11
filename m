From: "comonoid" <comonoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Idris won't find libgmp when linking compiled binaries
Date: Wed, 11 Nov 2015 17:34:56 +0000
Message-ID: <10450.c155856252@nixpkgs.nixlore.dev>
In-Reply-To: <10450@nixpkgs.nixlore.dev>
References: <10450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10450#issuecomment-155856252
X-GitHub-Login: comonoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Idris won't find libgmp when linking compiled binaries

Idris also won't find a gcc if i do not install it explicitly.
As i can guess, it's a dependency issue?

> As far as I know these issues should be fixed in Idris version 0.9.20

Is it worth to close this issue now or wait for 0.9.20?
