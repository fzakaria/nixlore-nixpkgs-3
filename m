From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `~/.profile` never gets called
Date: Thu, 04 Dec 2014 03:34:27 +0000
Message-ID: <5200.c65533086@nixpkgs.nixlore.dev>
In-Reply-To: <5200@nixpkgs.nixlore.dev>
References: <5200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5200#issuecomment-65533086
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aragnon: Pretty quick to call on ignorance of the issuer. However, 
unless proven otherwise (could it be related to my desktop environment) it still stands that 
`~.profile` does not actually influence my user shell environments (except for pre login shell). 
Now, what we want to know is whether this is expected or not according to linux standard way
of doing things. If not, this is an issue. Only otherwise it isn't.

As you suggest, I'm no linux expert but it is pretty counter intuitive that I get a greater
set of environment variables pre-login than post-login. It seems at first glance that it should be
the other way around.
