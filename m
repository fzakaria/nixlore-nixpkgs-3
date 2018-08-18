From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_4_18 mouse pointer does not move when using USB mouse
Date: Sat, 18 Aug 2018 14:37:28 +0000
Message-ID: <45165.c414062332@nixpkgs.nixlore.dev>
In-Reply-To: <45165@nixpkgs.nixlore.dev>
References: <45165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45165#issuecomment-414062332
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, you'd have to build the kernel over and over... and we currently don't have a good way to do that anyways. You could build a derivation that pulls the kernel sources off GitHub and then change the target sha over and over. Not sure it's worth the effort :)
