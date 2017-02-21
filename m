From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Wpa supplicant
Date: Tue, 21 Feb 2017 15:02:51 +0000
Message-ID: <13342.c281369238@nixpkgs.nixlore.dev>
In-Reply-To: <13342@nixpkgs.nixlore.dev>
References: <13342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13342#issuecomment-281369238
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is already a section in the manual on that http://nixos.org/nixos/manual/index.html#sec-wireless and it mostly contains the same information.

The "User configuration" and "I'm on a LiveCD and I can't manually connect to any wireless network" sections are not reproduced in the manual but I am not sure they bring any significant value.

More specifically, the first of this two sections is not specific to NixOS I think. People can find more information on how to configure wpa_supplicant via other sources. The wiki page was far from complete in that respect.

The LiveCD troubleshooting section is not really relevant for most users, who are encouraged to use the graphical LiveCD. The graphical LiveCD comes with NetworkManager and a graphical tool to connect to a wifi network. As for people who are crazy enough to boot from the non-graphical LiveCD while not having access to an Ethernet connection, they should probably be experimented enough to figure out what to do by themselves.

So I'd say we can close this issue, but other people may want to voice disagreeing opinions...
