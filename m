From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Changing versions of libraries shipped with GHC is hard
Date: Mon, 24 Nov 2014 12:46:22 +0000
Message-ID: <5099.c64189034@nixpkgs.nixlore.dev>
In-Reply-To: <5099@nixpkgs.nixlore.dev>
References: <5099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5099#issuecomment-64189034
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Configure the `distributive` build with `--enable-tests`. The test suite depends on `doctest` which depends on `ghc` which depends on `transformers`.
