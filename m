From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firewall blocks internal libvirtd packets
Date: Wed, 13 Jan 2016 22:16:08 +0000
Message-ID: <9067.c171454480@nixpkgs.nixlore.dev>
In-Reply-To: <9067@nixpkgs.nixlore.dev>
References: <9067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9067#issuecomment-171454480
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thats a very unintuitive side effect of enabling libvirt
On Wed, Jan 13, 2016 at 2:04 PM Domen Kožar notifications@github.com
wrote:

> I think we should just set networking.firewall.checkReversePath = false
> for libvirt
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/9067#issuecomment-171451627.
