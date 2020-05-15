From: "goertzenator" <goertzenator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces-scripted: fix dhcpcd when mac address set
Date: Fri, 15 May 2020 13:15:11 +0000
Message-ID: <87116.c629229535@nixpkgs.nixlore.dev>
In-Reply-To: <87116@nixpkgs.nixlore.dev>
References: <87116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87116#issuecomment-629229535
X-GitHub-Login: goertzenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I was finally able to try your suggested work-around but it did not work for me.  Possibly because I'm working on a bridge that may not yet exist when systemd wants to set its MAC address.

I should probably attempt a pure `networkd` setup to see if that works for me, but I have some learning to do before attempting that. (I wasn't even aware of it until your last message).
