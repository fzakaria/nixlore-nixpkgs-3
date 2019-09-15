From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/taskserver: Firewall is opened on all interfaces
Date: Sun, 15 Sep 2019 14:59:39 +0000
Message-ID: <68839.c531572716@nixpkgs.nixlore.dev>
In-Reply-To: <68839@nixpkgs.nixlore.dev>
References: <68839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68839#issuecomment-531572716
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tilpner: In addition to that option, I'd probably go for deprecation, removing the `allowedTCPPorts` definition entirely from the module and not open up those ports at all. The latter should be explicitly set by the user.
