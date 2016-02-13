From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add support for *.dmg archives on OS X
Date: Sat, 13 Feb 2016 17:15:11 +0000
Message-ID: <12969.c183705093@nixpkgs.nixlore.dev>
In-Reply-To: <12969@nixpkgs.nixlore.dev>
References: <12969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12969#issuecomment-183705093
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but as a feature (under a separate name) it's generally useful.

Any suggestions how we could do it? Maybe like `fetchzip` (so e.g. `fetchdmg`)?

> As an aside, I don't think we should use hdiutil or mounting for this. libdmg-hfsplus works fine for this sort of thing, is already packaged in nixpkgs, and doesn't require breaking out of the sandbox.

Great suggestion, far better than mounting :)
