From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot boot 14.02 pre on AMD UEFI system
Date: Tue, 21 Jan 2014 14:22:33 +0000
Message-ID: <1559.c32888702@nixpkgs.nixlore.dev>
In-Reply-To: <1559@nixpkgs.nixlore.dev>
References: <1559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1559#issuecomment-32888702
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cillianderoiste On master, all ISOs contain UEFI support.

@Raahul-Kumar Blacklisting may be the best approach to start. One thing you might test is booting with `boot.debug1mounts` on the kernel command line, then manually loading the fb driver to see if that indeed is what's causing the lockup.
