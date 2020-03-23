From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Introduce nix.buildLocation option
Date: Mon, 23 Mar 2020 22:37:16 +0000
Message-ID: <83166.c602893769@nixpkgs.nixlore.dev>
In-Reply-To: <83166@nixpkgs.nixlore.dev>
References: <83166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83166#issuecomment-602893769
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I prefer (ideally) to force nix-daemon to choose  /tmp, /var/ssd, or /var/spinning-disk depending of size of sources, and predicted overall usage.

I definitely won't to degrade performance of everything, pushing /tmp to spinning disks.  I actually had this solutuion, now generalized to nixos option, which I used couple years.  We discussed it in IRC yesterday, and I proposed to make this chanhe (it why I cast @cleverca22 here).

But you are right -- is an opinionated change, and point to discuss,
