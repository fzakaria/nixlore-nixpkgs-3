From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] full nixos inside docker
Date: Mon, 01 Sep 2014 23:11:00 +0000
Message-ID: <3779.c54096330@nixpkgs.nixlore.dev>
In-Reply-To: <3779@nixpkgs.nixlore.dev>
References: <3779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3779#issuecomment-54096330
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this should be enough, at least it Works for normal services.
On Sep 1, 2014 11:22 PM, "Michael Raskin" notifications@github.com wrote:

> > Can you please make console-getty optional based on boot.isContainer, or
> 
> Is "enable = boot.isContainer;" enough?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/3779#issuecomment-54092421.
