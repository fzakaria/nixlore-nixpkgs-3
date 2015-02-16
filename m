From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SecurityTool won't build
Date: Mon, 16 Feb 2015 22:22:14 +0000
Message-ID: <6247.c74581591@nixpkgs.nixlore.dev>
In-Reply-To: <6247@nixpkgs.nixlore.dev>
References: <6247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6247#issuecomment-74581591
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoops, I'm sure that override should be wrapped in a conditional and I just overlooked it

> On Feb 16, 2015, at 1:40 PM, Peter Simons notifications@github.com wrote:
> 
> @jwiegley, I don't know much about that override. @joelteon added that in 2dc7059. My guess is, though, that the Haskell override simply revealed the problem; it doesn't cause it. The real problem is that security_tool cannot find required header files like Security/SecCmsBase.h.
> 
> —
> Reply to this email directly or view it on GitHub.
