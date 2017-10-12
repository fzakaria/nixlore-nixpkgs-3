From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Opening luks devices fails when all have keyfiles set
Date: Thu, 12 Oct 2017 07:23:36 +0000
Message-ID: <29142.c336043555@nixpkgs.nixlore.dev>
In-Reply-To: <29142@nixpkgs.nixlore.dev>
References: <29142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29142#issuecomment-336043555
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a PoC that replaces the current manual command with a crypttab setup. It works for my case where I mount a disk late. I need to check if it also works for disks earlier in the boot, not the root disk which I think is special.

I will push my WIP branch later.
