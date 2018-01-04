From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Purescript-0.11.7 fails to compile on unstable (dependencies)
Date: Thu, 04 Jan 2018 23:55:07 +0000
Message-ID: <33355.c355433571@nixpkgs.nixlore.dev>
In-Reply-To: <33355@nixpkgs.nixlore.dev>
References: <33355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33355#issuecomment-355433571
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Either create an attribute for `ansi-terminal-0.6.*` and override that dependency specifically or alternatively, does jailbreaking it work?

Either way, getting it to build without upstream intervention is desirable imo as this is an important executable for non-haskell users.
