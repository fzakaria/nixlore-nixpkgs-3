From: "gdonval" <gdonval@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Libsigsegv-2.11 tests fail / cannot compile nix default environment
Date: Thu, 24 Aug 2017 15:03:15 +0000
Message-ID: <28464.c324662257@nixpkgs.nixlore.dev>
In-Reply-To: <28464@nixpkgs.nixlore.dev>
References: <28464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28464#issuecomment-324662257
X-GitHub-Login: gdonval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just committed a few changes to make that patch easy to enable. The standard overriding indeed won't work until that package is removed from `stdenv`.
