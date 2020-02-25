From: "yesbox" <yesbox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/upnp tests: NAT-PMP support and improvements
Date: Tue, 25 Feb 2020 18:18:32 +0000
Message-ID: <80984.c590993943@nixpkgs.nixlore.dev>
In-Reply-To: <80984@nixpkgs.nixlore.dev>
References: <80984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80984#issuecomment-590993943
X-GitHub-Login: yesbox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reviewing. Having tried the change I found it more busy and difficult for me to follow the testScript and the output of the test log. This is what it looks like:
https://github.com/yesbox/nixpkgs/blob/tests_upnp.nix2/nixos/tests/upnp.nix

I updated the current branch with more comments to make it more obvious what is internal/inside and external/outside, while keeping the short distinct names as an alternative.

Do you have a preference?
