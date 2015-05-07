From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Replace obsolete Haskell code with Haskell NG
Date: Thu, 07 May 2015 09:14:29 +0000
Message-ID: <7465.c99787466@nixpkgs.nixlore.dev>
In-Reply-To: <7465@nixpkgs.nixlore.dev>
References: <7465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7465#issuecomment-99787466
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar, that job provides binaries for our users. We can remove it if we build those binaries as part of release.nix instead.
