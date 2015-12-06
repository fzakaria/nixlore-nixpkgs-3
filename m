From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl --user stopped working
Date: Sun, 06 Dec 2015 21:05:57 +0000
Message-ID: <11480.c162347404@nixpkgs.nixlore.dev>
In-Reply-To: <11480@nixpkgs.nixlore.dev>
References: <11480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11480#issuecomment-162347404
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Me too, and I noticed that I had this unmount-everything problem only on
machines with that line in `configuration.nix`. I was lazy to debug it,
so I simply removed it and it worked. It might have coincided with
systemd update, though, but it's a food for thought.
