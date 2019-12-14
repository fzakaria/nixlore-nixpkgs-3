From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phpfpm: run as non root user for enhanced security
Date: Sat, 14 Dec 2019 16:48:33 +0000
Message-ID: <73223.c565733427@nixpkgs.nixlore.dev>
In-Reply-To: <73223@nixpkgs.nixlore.dev>
References: <73223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73223#issuecomment-565733427
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that the correct way to make `phpfpm` run as a non `root` user is to use `systemd`. This PR doesn't really aim to accomplish much beyond running as a non `root` user. I'm happy to let this sit for a while because I don't think there is a great way to accomplish this without `systemd` sockets.
