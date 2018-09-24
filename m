From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: add hostname to /etc/hosts by default, simplify
Date: Mon, 24 Sep 2018 19:05:57 +0000
Message-ID: <47241.c424089168@nixpkgs.nixlore.dev>
In-Reply-To: <47241@nixpkgs.nixlore.dev>
References: <47241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47241#issuecomment-424089168
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> localhost can resolve to something other than 127.0.0.1

Right, I didn't think about that.

> Probably add assert and warning that forbids redefining localhost in `networking.hosts`?

Right, `assert` seems the best option. Will do.
