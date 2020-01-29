From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages: 4.19 -> 5.4
Date: Wed, 29 Jan 2020 00:47:47 +0000
Message-ID: <78713.c579542497@nixpkgs.nixlore.dev>
In-Reply-To: <78713@nixpkgs.nixlore.dev>
References: <78713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78713#issuecomment-579542497
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (Something I wanted to write way before people chimed in about issues.)
> 
> Anyone's pet issue with the latest kernel is irrelevant to the question of changing the default, I believe. The previous LTS, 4.19, is still available. There will _always_ be issues for a subset of users with different kernel versions.
> 
> Unless there were egregious regressions or bugs in the newer kernel, waiting until 20.09 is only punting the issue 6 months. There will not be a new LTS to move to in the next 6 months. 4.19 is slated for a December 2020 EOL.
> 
> Furthermore, sticking with an older release really hampers adoption on new devices, as new hardware is released, especially on laptops, it often becomes the case we need to point users towards the "new kernel" variant of the ISO.
> 
> Though, considering that intel iGPU issue, which I'm pretty sure I faced with 5.2 or 5.3 while test running it, it would be good to list this as an "errata" for the release, or something. It is bound to become a new common grievance.

I agree fully and ref https://github.com/NixOS/nixpkgs/issues/69687, punting to another release is a practice that will achieve nothing. I'm pretty sure this particular issue is affecting a lot of people so it's really inevitable people to be aware of it, it just shouldn't be a discussion we're having to why we **shouldn't** upgrade the default.  But as you mentioned, something like an errata or anything is needed.
