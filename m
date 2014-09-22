From: "fmap" <fmap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd service: add network.{host,port} options
Date: Mon, 22 Sep 2014 13:22:26 +0000
Message-ID: <4084.c56371406@nixpkgs.nixlore.dev>
In-Reply-To: <4084@nixpkgs.nixlore.dev>
References: <4084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4084#issuecomment-56371406
X-GitHub-Login: fmap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To test a module, I'll usually write a standalone nixops deployment and validate changes in a virtual machine. In this case though, that wasn't necessary -- the change introduced a syntax error which was picked up in trying to evaluate my system configuration (which uses nixpkgs, though not MPD.)
