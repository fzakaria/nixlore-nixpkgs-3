From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Designing a port-knocking NixOS module
Date: Thu, 23 Jul 2015 08:10:48 +0000
Message-ID: <8938.c124017395@nixpkgs.nixlore.dev>
In-Reply-To: <8938@nixpkgs.nixlore.dev>
References: <8938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8938#issuecomment-124017395
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin yes I have a situation: there's no need to restrict people setups. It makes sense what you say, for your own case only. I personally had only one port with knocking, and everything else not (like port 22 and 80).

How does the port knocking software work? Maybe it just creates an independent chain in iptables and it's easy to integrate with the nixos firewall.
