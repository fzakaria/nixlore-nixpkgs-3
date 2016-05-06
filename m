From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: 4.5.2 -> 4.5.3
Date: Fri, 06 May 2016 15:22:20 +0000
Message-ID: <15277.c217472424@nixpkgs.nixlore.dev>
In-Reply-To: <15277@nixpkgs.nixlore.dev>
References: <15277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15277#issuecomment-217472424
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm Speaking of grsecurity, I installed it last weekend. Is it normal that I cannot `nixos-rebuild switch` running grsecurity? :D What am I missing?
It tells me about not being allowed to unmount my root filesystem, causing nixos-rebuild to fail.

Is there additional config one needs to put in place other than switching the kernel?
