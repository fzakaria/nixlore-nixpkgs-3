From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: racket broken since 6.10 introduced back in August
Date: Fri, 23 Feb 2018 22:02:31 +0000
Message-ID: <34576.c368151315@nixpkgs.nixlore.dev>
In-Reply-To: <34576@nixpkgs.nixlore.dev>
References: <34576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34576#issuecomment-368151315
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh! Great find, never really crossed my mind that the CFLocale* CFString* symbols might not be from CoreFoundation.
