From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openvswitch : upgrade 2.5.4 -> 2.9.2 and vlans
Date: Fri, 06 Jul 2018 14:03:03 +0000
Message-ID: <35127.c403043717@nixpkgs.nixlore.dev>
In-Reply-To: <35127@nixpkgs.nixlore.dev>
References: <35127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35127#issuecomment-403043717
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@netixx ssh setup was simple, no interface binding took place and unfortunately this is a headless setup with no other way to access it after the lockout.

I might set up a VM to check its behaviour, but for the time being I have followed your suggestion to use networkd and so far, so good.

In my previous setup I had a static IP address, but the NixOS module does create by default an internal port with the bridge's name, so dhcpd might have causing the problem.

Anything else I could do to get this merged?
