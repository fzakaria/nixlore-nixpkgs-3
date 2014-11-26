From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [ATI] X11 broken: display sleeps and won't wake
Date: Wed, 26 Nov 2014 23:37:01 +0000
Message-ID: <5101.c64726357@nixpkgs.nixlore.dev>
In-Reply-To: <5101@nixpkgs.nixlore.dev>
References: <5101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5101#issuecomment-64726357
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Unfortunately I'm away from that computer until Sunday night and it can't boot unattended.  For now, here's one more existing X.0.log log: https://gist.github.com/falsifian/45f66a135d6273011c1b

I _think_ this is with `[ "ati" ]`.  There aren't any kernel parameters (the log file confirms that).  It's only for kernel 3.17.4 though.  One additional note is that X.0.log.old was generated just 1 second earlier.
