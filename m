From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix haddock building for unicode packages
Date: Mon, 26 Aug 2013 09:59:04 +0000
Message-ID: <864.c23253445@nixpkgs.nixlore.dev>
In-Reply-To: <864@nixpkgs.nixlore.dev>
References: <864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/864#issuecomment-23253445
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch will cause re-compilation of all Haskell packages, so it should go into the `stdenv-updates` branch. I'll commit it there in a moment.
