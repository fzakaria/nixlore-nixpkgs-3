From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate replacing makeWrapper shell script with an executable
Date: Mon, 13 Apr 2015 16:54:46 +0000
Message-ID: <1263.c92423849@nixpkgs.nixlore.dev>
In-Reply-To: <1263@nixpkgs.nixlore.dev>
References: <1263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1263#issuecomment-92423849
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also the previous discussion at
http://lists.science.uu.nl/pipermail/nix-dev/2014-November/014984.html
where execline was proposed as an option...

On Mon, Apr 13, 2015 at 6:49 PM Domen Kožar notifications@github.com
wrote:

> I would mostly need this for wrappers to preserve shell environment.
> Currently if I run tox, it wraps the tox executable in a bash script and
> it doesn't include current shell environment.
> 
> Current workaround is to use source $(which tox)
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/1263#issuecomment-92422902.
