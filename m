From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker.nix: Add options for named volumes and networks
Date: Wed, 17 Jul 2019 19:49:43 +0000
Message-ID: <64580.c512542842@nixpkgs.nixlore.dev>
In-Reply-To: <64580@nixpkgs.nixlore.dev>
References: <64580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64580#issuecomment-512542842
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it does not change a lot in terms of additonal complexity, but provides a separation between what is a basically systemd unit for docker and all our custom abstraction over it. 

The problem is that nixos is already bloated from my point of view, and especially nixpkgs and I'm not against additional abstraction, especially if it provides value to multiple users. Let's just keep it separated, so in the future it can be easier to refactor, does this makes sense?
