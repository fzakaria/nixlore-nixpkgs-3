From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start docker daemon in NixOS container
Date: Fri, 01 Sep 2017 10:35:36 +0000
Message-ID: <28659.c326548644@nixpkgs.nixlore.dev>
In-Reply-To: <28659@nixpkgs.nixlore.dev>
References: <28659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28659#issuecomment-326548644
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know how nixos container works, but this could be a privilege issue. With Docker, I would try to run the container with "--privileged=false" to see if it the cause or not.
Sorry, only my 2 cents...
