From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Mon, 23 Jul 2018 03:34:54 +0000
Message-ID: <41340.c406929888@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-406929888
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot @domenkozar and @dezgeg!

I'd love to test this when hyrda finishes building it.

How can I figure out when Hydra has finished building it?  When I go to https://hydra.nixos.org/jobset/nixpkgs/staging-next, I see a list of evaluations, but I can't tell which are finished and which still haven't been built.  Also, I'm not sure which ones contain the commit from @dezgeg you linked to above.

Is there a guide to using Hydra you would recommend?
