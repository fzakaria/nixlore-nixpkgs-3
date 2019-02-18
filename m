From: "illegalprime" <illegalprime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl's TermReadKey fails to cross compile to armv7
Date: Mon, 18 Feb 2019 05:35:41 +0000
Message-ID: <54510.c464591678@nixpkgs.nixlore.dev>
In-Reply-To: <54510@nixpkgs.nixlore.dev>
References: <54510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54510#issuecomment-464591678
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like yocto has to do a hack for this module as well:
http://cgit.openembedded.org/meta-openembedded/tree/meta-perl/recipes-perl/libterm/libterm-readkey-perl_2.37.bb?h=master
