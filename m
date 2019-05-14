From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs: remove souper-2017-03-23
Date: Tue, 14 May 2019 23:14:06 +0000
Message-ID: <61509.c492444639@nixpkgs.nixlore.dev>
In-Reply-To: <61509@nixpkgs.nixlore.dev>
References: <61509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61509#issuecomment-492444639
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean, do we really need that for *every single package removal*? If this was a seriously well known package that fell by the wayside, was a woeful security nightmare or superseded by something else -- I would fully agree. But honestly -- how many users of Souper are there? Probably like 15, all of them work at a university, and likely ~1-2 of them use NixOS. And if they *are* using Souper, they probably want a version that's more than 2 years old! So the actual amount of users is effectively zero, I'd think.

I don't think this needs any kind of deprecation/throw in `aliases` or whatnot; it likely has been *built by Hydra* 50 times more than it has ever actually *been downloaded*, I would assume. It is literally not worth adding the line in the file for it.
