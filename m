From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] texlive: 2015 -> 2016
Date: Tue, 09 Aug 2016 16:53:34 +0000
Message-ID: <16391.c238616828@nixpkgs.nixlore.dev>
In-Reply-To: <16391@nixpkgs.nixlore.dev>
References: <16391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16391#issuecomment-238616828
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ...obsoleted for ages by fontconfig...

I see. Then I guess it's just for a few of the visual tools then.

> sstif in parameters but it isn't passed down to any package so it

Thanks for confirming that. I figured _"--without-x"_ will make sure that's the case but I couldn't be sure. If you're not going to omit lesstif altogether, I'd still like to see it replaced with motif. Even if it's not being evaluated as is, people might still want to build xdvi and the likes.

Regardless, whichever you decide, you can close https://github.com/NixOS/nixpkgs/issues/17359 when you're done. texlive was the last package holding it back.

Thanks :)
