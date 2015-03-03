From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add information about git-based pkgs
Date: Tue, 03 Mar 2015 04:54:40 +0000
Message-ID: <6539.c76887152@nixpkgs.nixlore.dev>
In-Reply-To: <6539@nixpkgs.nixlore.dev>
References: <6539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6539#issuecomment-76887152
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some form of standard date-based versioning for the vast majority of VCS packages is sorely needed. I also agree with adding a mandatory, uniform tag, whether it's `-nixpkg` or something else, to all "unofficial" versions

_That said..._

**< :bike: >**

Some packages use `git describe` or similar to provide a more descriptive version string in their interface and/or documentation. In those specific cases, it would be a tiny step back (or downright confusing) to enforce a different scheme at the packaging level, and it would be nice to have a (documented!) way around that formatting **must**. The tag would remain in all cases.

**</ :bike: >**
