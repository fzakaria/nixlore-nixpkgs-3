From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow Git-annex to build, using fsnotify, on Darwin
Date: Wed, 07 May 2014 09:15:48 +0000
Message-ID: <2519.c42405394@nixpkgs.nixlore.dev>
In-Reply-To: <2519@nixpkgs.nixlore.dev>
References: <2519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2519#issuecomment-42405394
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, Cabal figures out an optimal flag assignment for the environment it's building in. We specify the flags in the Nix build expression mostly to document the intended configuration. The build result would be the same even if we wouldn't give those flags.
