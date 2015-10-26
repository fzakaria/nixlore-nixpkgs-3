From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error installing python2.7-pandas-0.16.2 package
Date: Mon, 26 Oct 2015 20:08:27 +0000
Message-ID: <9207.c151268182@nixpkgs.nixlore.dev>
In-Reply-To: <9207@nixpkgs.nixlore.dev>
References: <9207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9207#issuecomment-151268182
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks better  with the latest versions. Yet, still fails on Darwin, because a test depends on OS X cliptool utilities /usr/bin/pbcopy /usr/bin/pbpaste not available in build sandbox.
