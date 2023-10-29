From: "dscottboggs" <dscottboggs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use fallback mechanism in GRUB to automatically recover unbootable system
Date: Sun, 29 Oct 2023 10:16:40 +0000
Message-ID: <26332.c1784056795@nixpkgs.nixlore.dev>
In-Reply-To: <26332@nixpkgs.nixlore.dev>
References: <26332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26332#issuecomment-1784056795
X-GitHub-Login: dscottboggs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just want to leave a note here, this is from K900 in the Matrix chat:

> The way this will likely happen is via systemd-boot and automatic boot assessment
> We don't support it yet
> But we will eventually probably

So for anyone else interested in this, Grub is the wrong place to look.

It also appears that some progress has been made already on this in #84204
