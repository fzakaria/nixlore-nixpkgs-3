From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openvswitch : upgrade 2.5.4 -> 2.9.2 and vlans
Date: Tue, 20 Feb 2018 07:18:25 +0000
Message-ID: <35127.c366887246@nixpkgs.nixlore.dev>
In-Reply-To: <35127@nixpkgs.nixlore.dev>
References: <35127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35127#issuecomment-366887246
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought about `extraOvsctlCmds` too but I didn't want to repeat interface names in multiple places...

Thank you for looking at this ! I have to play with the `slaves` variables a bit to make it work (e.g. for `dhcpcd`, if the attached interface is a virtual or internal then we should be able to do dhcp on it).
