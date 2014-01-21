From: "Raahul-Kumar" <Raahul-Kumar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot boot 14.02 pre on AMD UEFI system
Date: Tue, 21 Jan 2014 12:19:43 +0000
Message-ID: <1559.c32868161@nixpkgs.nixlore.dev>
In-Reply-To: <1559@nixpkgs.nixlore.dev>
References: <1559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1559#issuecomment-32868161
X-GitHub-Login: Raahul-Kumar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a radeon driver.
On 21 Jan 2014 21:19, "cillianderoiste" notifications@github.com wrote:

> I'm not sure if you need to use a particular iso for UEFI support. Apart
> from that, are there any display issues when it freezes? Which GPU do you
> have? It might be worth blacklisting frame buffer modules e.g.
> modprobe.blacklist=nvidiafb
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/1559#issuecomment-32845491
> .
