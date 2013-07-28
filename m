From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boost 1.53 multithreaded
Date: Sun, 28 Jul 2013 12:07:51 +0000
Message-ID: <784.c21682529@nixpkgs.nixlore.dev>
In-Reply-To: <784@nixpkgs.nixlore.dev>
References: <784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/784#issuecomment-21682529
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, Jul 28, 2013 at 05:06:51AM -0700, Peter Simons wrote:

> > Maybe we should symlink the appropriately-patterned names? 
> 
> The logic that determines these tagged libraries names is really weird. I would not want to re-implement that logic in Nix. 

It's quite usual not to have the tags on unix. They are most meaningful on
platforms like windows, I think.

I vote for fixing the single program among dozens that doesn't know how to find
them.
