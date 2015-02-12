From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Link against lua correctly
Date: Thu, 12 Feb 2015 21:00:26 +0000
Message-ID: <6311.c74151730@nixpkgs.nixlore.dev>
In-Reply-To: <6311@nixpkgs.nixlore.dev>
References: <6311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6311#issuecomment-74151730
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, not clear why it isn't done automatically. Perhaps just an upstream
bug? It's not as if -llua would work outside of Nix either, and it's pretty
rare to see people explicitly putting versions in their library parameters.

On Thursday, February 12, 2015, lethalman notifications@github.com wrote:

> @joelteon https://github.com/joelteon not sure, but In principle I'd
> make liblua.dylib a symlink like it's done on linux.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/6311#issuecomment-74151422.
