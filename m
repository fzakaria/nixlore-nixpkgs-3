From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Initialize Hound package / module
Date: Sun, 16 Oct 2016 17:14:03 +0000
Message-ID: <19498.c254059799@nixpkgs.nixlore.dev>
In-Reply-To: <19498@nixpkgs.nixlore.dev>
References: <19498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19498#issuecomment-254059799
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor guh, sorry. :flushed: 

I fixed hound in https://github.com/NixOS/nixpkgs/commit/104d6965af3254a2fc6777de847abd1c7b4af237

and in testing found another PR broke it as well, which I fixed in https://github.com/NixOS/nixpkgs/commit/33ac1e1d63f6f2f4f6b997a8688233102867acd2 (/cc @Profpatsch, @Mic92 to learn what I just learned, too :) )

is this the best way to find these sorts of errors in the future?

This seems like a _really_ good test to have in Travis-CI -- which _shouldn't_ be so hard to run as to fail regularly.
