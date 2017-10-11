From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualbox: Cannot load kernel modules
Date: Wed, 11 Oct 2017 17:11:36 +0000
Message-ID: <30316.c335880822@nixpkgs.nixlore.dev>
In-Reply-To: <30316@nixpkgs.nixlore.dev>
References: <30316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30316#issuecomment-335880822
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, apparently the VirtualBox build segfaults when you try to build it while on the Copperhead kernel... Booting into a vanilla 4.13 and trying again :)
