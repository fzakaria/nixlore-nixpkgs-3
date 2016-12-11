From: "montag451" <montag451@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add macvlan support for declarative containers
Date: Sun, 11 Dec 2016 10:13:45 +0000
Message-ID: <20935.c266273720@nixpkgs.nixlore.dev>
In-Reply-To: <20935@nixpkgs.nixlore.dev>
References: <20935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20935#issuecomment-266273720
X-GitHub-Login: montag451
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kampfschlaefer Yes I could ping from the host but I would have to create another macvlan (on the host) on the same network than `eth1`. So it would complicate the test because I would end up with two interfaces on the same network. Do you know if it's possible to prevent the test framework to automatically assign an IP to `eth1`? By the way, thank for you review, it's really valuable for newcomer like me!
