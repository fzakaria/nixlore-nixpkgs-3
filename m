From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Containers with private networking + host's NAT enabled does not have external connectivity
Date: Tue, 21 Jul 2020 22:40:18 +0000
Message-ID: <72580.c662143165@nixpkgs.nixlore.dev>
In-Reply-To: <72580@nixpkgs.nixlore.dev>
References: <72580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72580#issuecomment-662143165
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be useful if we could create a test to demonstrate this failing. I see there are related tests already written for example: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/containers-ip.nix
