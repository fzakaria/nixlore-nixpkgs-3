From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "texlive-bin" fails to build in recent evaluation on Darwin
Date: Sat, 24 Mar 2018 22:57:43 +0000
Message-ID: <37719.c375930995@nixpkgs.nixlore.dev>
In-Reply-To: <37719@nixpkgs.nixlore.dev>
References: <37719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37719#issuecomment-375930995
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried adding it to the pkg-config flags https://github.com/LnL7/nixpkgs/commit/ce6ef98e879076ee3464df399f7d887ee112df8c, but that causes other problems and AFAIK there's nothing like CXXFLAGS.
