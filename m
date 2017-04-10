From: "jeaye" <jeaye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcre doesn't build with PaX
Date: Mon, 10 Apr 2017 16:56:24 +0000
Message-ID: <19468.c293011554@nixpkgs.nixlore.dev>
In-Reply-To: <19468@nixpkgs.nixlore.dev>
References: <19468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19468#issuecomment-293011554
X-GitHub-Login: jeaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Apr 10, 2017 at 08:49:05AM -0700, Vladimír Čunát wrote:
> No other progress, most likely.

That's unfortunate. PCRE is effectively broken for anyone running 17.03 with grsecurity = true, right? That seems like something that should be affecting a lot of people, so I'm surprised there isn't much activity on this issue.
