From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell: Can't find latest version of package even though nix-env does.
Date: Wed, 10 Dec 2014 23:01:13 +0000
Message-ID: <5289.c66540947@nixpkgs.nixlore.dev>
In-Reply-To: <5289@nixpkgs.nixlore.dev>
References: <5289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5289#issuecomment-66540947
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens Thanks for the quick reply! 

Just tried running channel update as root and then rebuild switch, but I got the same problem.

I looked at the list of channels as normal user and root. Under normal user I have one channel and that is the `nixpkgs http://nixos.org/channels/nixpkgs-unstable`. However when looking at the channel list as root I had both the `nixos` channel from install and the `nixpkgs` channel. Could that have something to do with it?
