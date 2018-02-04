From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: racket broken since 6.10 introduced back in August
Date: Sun, 04 Feb 2018 22:38:24 +0000
Message-ID: <34576.c362946365@nixpkgs.nixlore.dev>
In-Reply-To: <34576@nixpkgs.nixlore.dev>
References: <34576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34576#issuecomment-362946365
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds on darwin should use clang instead of gcc, unless it's really necessary.
