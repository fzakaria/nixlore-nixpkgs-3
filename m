From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch to systemd-networkd
Date: Tue, 22 Sep 2015 16:37:08 +0000
Message-ID: <10001.c142343025@nixpkgs.nixlore.dev>
In-Reply-To: <10001@nixpkgs.nixlore.dev>
References: <10001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10001#issuecomment-142343025
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the timeline for it? I'm a little bit worried that by dropping the scripted implementation it gets quite hard to realize network setups that `systemd-networkd` was not specifically designed for. Network setups that can be realized within the scripted implementation, like, e.g., #10000, would have to be implemented, and upstreamed, in `systemd-networkd`. Well, I can clearly see the advantages of when things work within `systemd-networkd`, but I wouldn't rush to drop the currently scripted implementation.
