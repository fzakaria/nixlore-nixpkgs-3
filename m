From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor module: expose control socket
Date: Sat, 16 Sep 2017 14:06:41 +0000
Message-ID: <28938.c329970390@nixpkgs.nixlore.dev>
In-Reply-To: <28938@nixpkgs.nixlore.dev>
References: <28938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28938#issuecomment-329970390
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean one way would be `controlSocket.enable` and `controlSocket.path` options, as user would else need to know that `/var/run/tor/control` is where socket should be.
