From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dysnomia: explain what dysnomia is.
Date: Sun, 15 Mar 2020 02:34:12 +0000
Message-ID: <82623.c599159646@nixpkgs.nixlore.dev>
In-Reply-To: <82623@nixpkgs.nixlore.dev>
References: <82623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82623#issuecomment-599159646
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might just make sense to remove this module instead. It references at least 2 NixOS options which don't exist anymore, so I'm guessing the module doesn't even work. I have made mention of this to @svanderburg on at least one occasion, but never got a reply back :man_shrugging:

I suggest not merging this PR as is, but instead modify it to remove (or fix!) the module. I didn't suggest fix as a first resort because if no one has reported it as broken yet I guess no uses it...
