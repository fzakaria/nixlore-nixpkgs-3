From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/96] Staging next
Date: Tue, 28 May 2019 21:10:14 +0000
Message-ID: <61657.c496691231@nixpkgs.nixlore.dev>
In-Reply-To: <61657@nixpkgs.nixlore.dev>
References: <61657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61657#issuecomment-496691231
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc any idea why there are permanently so many aborted jobs for darwin on Hydra? (or whom to ask)  Most of these print a message like:
> Aborted: cannot  connect to ‘root@c6279b03.packethost.net’: Warning: Permanently added  the ED25519 host key for IP address '147.75.70.201' to the list of known  hosts. root@c6279b03.packethost.net: Permission denied (publickey).
