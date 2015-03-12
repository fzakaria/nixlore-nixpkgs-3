From: "nmikhailov" <nmikhailov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: linux file capabilities
Date: Thu, 12 Mar 2015 18:18:26 +0000
Message-ID: <6768.c78554089@nixpkgs.nixlore.dev>
In-Reply-To: <6768@nixpkgs.nixlore.dev>
References: <6768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6768#issuecomment-78554089
X-GitHub-Login: nmikhailov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman I wonder if there are such programs. Well ok, copying will work in some cases(I just tested with dumpcap, it works) but it looks even worse and hacky to me, because now we copy potentially large binaries out of nixstore where they belong and loose all nix features. And it doesn't work without nixos.
