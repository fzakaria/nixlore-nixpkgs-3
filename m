From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing 0.11.25 -> 0.12.2
Date: Mon, 23 Nov 2015 16:26:31 +0000
Message-ID: <10952.c158986742@nixpkgs.nixlore.dev>
In-Reply-To: <10952@nixpkgs.nixlore.dev>
References: <10952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10952#issuecomment-158986742
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. I'm trying to figure out the dependency to those factored-out go packages. Interestingly in the syncthing repository there is lib/protocol in addition to the separate protocol repository. I might be oblivous to some detail about go, but it looks like syncthing packages its own version and the protocol dependency here is superfluous ... 

I'm currently waiting for the OS X userland to rebuilt (no binary packages yet) so I can try out my changes. I added v11 and v12 packages and made the service configurable. I guess this will take a while.
