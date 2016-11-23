From: "pingberlin" <pingberlin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to get latest grsecurity kernel on nixos-stable
Date: Wed, 23 Nov 2016 04:55:11 +0000
Message-ID: <20640.c262434628@nixpkgs.nixlore.dev>
In-Reply-To: <20640@nixpkgs.nixlore.dev>
References: <20640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20640#issuecomment-262434628
X-GitHub-Login: pingberlin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the heads up. I should "nix-channel --update" more often... my fault.

1. So there should be another ticket about the grsec-module accepting non-grsecurity kernel packages? And this one should get closed?

2. Is there a current best practice snippet floating around on overriding the kernel to a newer version with grsecurity-patches and my own kernel config file? Or is this the wrong place to ask and I should rather dig through the Nix internals and update the wiki myself?
