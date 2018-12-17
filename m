From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wireguard: unable to route all traffic through interface
Date: Mon, 17 Dec 2018 21:29:51 +0000
Message-ID: <51258.c448005659@nixpkgs.nixlore.dev>
In-Reply-To: <51258@nixpkgs.nixlore.dev>
References: <51258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51258#issuecomment-448005659
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I needed to set `networking.firewall.checkReversePath = "loose";`. Does that work?
