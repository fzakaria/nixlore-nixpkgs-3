From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: nixos-assimilate: Turn currently running system into NixOS
Date: Sun, 17 Apr 2016 19:29:40 +0000
Message-ID: <2079.c211092358@nixpkgs.nixlore.dev>
In-Reply-To: <2079@nixpkgs.nixlore.dev>
References: <2079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2079#issuecomment-211092358
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@elitak `cat customConfig.optional nixos-infect | ssh root@targethost bash` is a fragile construct. If you make it such that you first copy the code to the host and then execute it in a remote `screen` for example, it wouldn't be. I didn't look further than that, but I am happy to see people moving in this direction.
