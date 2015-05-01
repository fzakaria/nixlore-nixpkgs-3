From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager and dnsmasq binary
Date: Fri, 01 May 2015 11:52:20 +0000
Message-ID: <7593.c98114498@nixpkgs.nixlore.dev>
In-Reply-To: <7593@nixpkgs.nixlore.dev>
References: <7593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7593#issuecomment-98114498
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm  confused, does it work now? It's obviously not looking for dnsmasq where it should. It should use a path in the nix store.
