From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build nodejs sqlite package
Date: Wed, 08 Mar 2017 09:02:48 +0000
Message-ID: <4842.c284985678@nixpkgs.nixlore.dev>
In-Reply-To: <4842@nixpkgs.nixlore.dev>
References: <4842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4842#issuecomment-284985678
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem isn't with `/usr/bin/env` AFAIU, simply reported by it (like the all-too-popular `bash: some-executable-that-definitely-exists: No such file or directory` ). Regardless, `nodePackages.ghost` also no longer exists (keep in mind I've gone and necroed an issue back from 2014) so I don't think it's really relevant any more and should be closed — I'm just going through old issues and looking to get those that are no longer actual issues closed.

It could also be that this was before /usr/bin/env existed in nixos — again, this is a very old issue.
