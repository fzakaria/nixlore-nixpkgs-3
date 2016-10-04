From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pysaml depends on pythonFull?
Date: Tue, 04 Oct 2016 20:32:18 +0000
Message-ID: <19225.c251504320@nixpkgs.nixlore.dev>
In-Reply-To: <19225@nixpkgs.nixlore.dev>
References: <19225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19225#issuecomment-251504320
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This goes back to an earlier question I raised about how much is this whole "minimal python" thing buying us in the grand scheme of things? Is it 100MB of closure difference or a handful? At first glance (as a relative newcomer to the python infrastructure but not to Nix), it feels like it's making things less accessible to newbies in hard-to-discover ways. Like Newbie does `nix-env -iA python` and ends up with a python that doesn't ship `dbm` or ncurses support, which makes them think that Nix is weird and stupid.
