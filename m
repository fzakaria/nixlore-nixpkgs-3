From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stage-1: fix predictable interface names in initrd
Date: Sun, 09 Feb 2020 13:27:38 +0000
Message-ID: <79532.c583845316@nixpkgs.nixlore.dev>
In-Reply-To: <79532@nixpkgs.nixlore.dev>
References: <79532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79532#issuecomment-583845316
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works perfectly for me on nixos-unstable-small with an sshd-based ZFS key loading setup, yay!

I'm not sure whether flushing the configuration and bringing down the interface before stage2 is the correct default, but I don't feel qualified to judge one way or the other.
