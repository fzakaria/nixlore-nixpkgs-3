From: "joncojonathan" <joncojonathan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KeePass does not work with TLSv1.2
Date: Mon, 29 Jan 2018 20:35:20 +0000
Message-ID: <31859.c361377639@nixpkgs.nixlore.dev>
In-Reply-To: <31859@nixpkgs.nixlore.dev>
References: <31859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31859#issuecomment-361377639
X-GitHub-Login: joncojonathan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR https://github.com/NixOS/nixpkgs/pull/34358 pointed out there was `mono54`, which is more up to date than the mono50 I initially targeted.  I'd forgotten it existed (I first researched this a month ago).  

I'm looking at building this with `mono54` at the moment.
