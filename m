From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Jenkins enhancement
Date: Wed, 23 Dec 2015 13:21:00 +0000
Message-ID: <11897.c166892212@nixpkgs.nixlore.dev>
In-Reply-To: <11897@nixpkgs.nixlore.dev>
References: <11897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11897#issuecomment-166892212
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

urlPrefix and prefix sound like same semantics. host and listenAddress do not (IMHO).

I'm no network expert either. Surprised that curl 0.0.0.0 worked :-)

I'll rename host to listenAddress when I get back to my computer, if no objections.
