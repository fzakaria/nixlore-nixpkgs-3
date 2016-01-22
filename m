From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Suggestion: tag all channel releases in nixpkgs-channels repo (example: nixos-unstable-20160122-1505)
Date: Fri, 22 Jan 2016 16:02:47 +0000
Message-ID: <12548.c173962091@nixpkgs.nixlore.dev>
In-Reply-To: <12548@nixpkgs.nixlore.dev>
References: <12548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12548#issuecomment-173962091
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that old channel releases do get deleted, and cache.nixos.org does get GC'ed every once in a while, so it's not the case that all these tags would have binaries in the cache.

The Git revisions for channel releases are available in the git-revision directory of each release, e.g. https://nixos.org/releases/nixos/15.09/nixos-15.09.660.ca8f159/git-revision. And of course the short rev is part of the release name.
