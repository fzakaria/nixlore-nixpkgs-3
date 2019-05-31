From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider using upstream dependencies for networkd,resolved,timesyncd, machines.target, remotes.target etc
Date: Fri, 31 May 2019 13:52:25 +0000
Message-ID: <48840.c497716547@nixpkgs.nixlore.dev>
In-Reply-To: <48840@nixpkgs.nixlore.dev>
References: <48840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48840#issuecomment-497716547
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm closing this. the "units" that are in `factory` folder are just `.wants` relationships.  they do not actually contain any unit values that we could diverge from
