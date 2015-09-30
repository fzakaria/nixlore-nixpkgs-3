From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go: multiple package outputs(?) undocumented
Date: Wed, 30 Sep 2015 17:03:23 +0000
Message-ID: <10149.c144477964@nixpkgs.nixlore.dev>
In-Reply-To: <10149@nixpkgs.nixlore.dev>
References: <10149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10149#issuecomment-144477964
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe, if go could output shared libraries. Interestingly this isn't a
focus of the language as Google is really only concerned with static
linking. Maybe you could write a shell source file and store some object
files for the real version and include that.

On Wed, Sep 30, 2015, 05:09 Daniel Peebles notifications@github.com wrote:

> @wkennington https://github.com/wkennington is there not a way to not
> include source of dependencies in Go? What if someone were to write a
> closed-source library?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/10149#issuecomment-144376194.
