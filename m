From: "m1m3-50" <m1m3-50@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: nimbra: init at 0.1.87
Date: Sun, 27 Dec 2026 12:30:32 +0000
Message-ID: <602322.c8120352356@nixpkgs.nixlore.dev>
In-Reply-To: <602322@nixpkgs.nixlore.dev>
References: <602322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602322#issuecomment-8120352356
X-GitHub-Login: m1m3-50
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261227123032.lh1Ni2KbH0SWChYu0uT3g8-dCDKLBsAjoRbL35aGiBM@z>

Hey @amz-x ! Thanks for reaching out and for mentioning `wpewebkit`, since this made me realize that I am, in fact, missing it here (while unnecessarily wiring `webkitgtk` instead); the build was working on my PC and the app did as well, so I never noticed the issue... until you mentioned it! 

I wonder what would be the best way forward here...
Since `nimbra` indeed depends on `wpewebkit` and you have it packaged in your own repo, would it be an idea for you to submit the `wpewebkit` package first, so I could add it as a dependency here? 
Alternatively, I could also add it as a part of this PR, would you be OK with that?

In the meantime, I updated my package.nix to drop the unnecessary dependencies from the list and marked this PR as WIP, until the `wpewebkit` matter is sorted out.
