From: "mightybyte" <mightybyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add a callHackage variant that doesn't require all-cabal-hashes
Date: Wed, 30 Jan 2019 04:07:53 +0000
Message-ID: <52848.c458804593@nixpkgs.nixlore.dev>
In-Reply-To: <52848@nixpkgs.nixlore.dev>
References: <52848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52848#issuecomment-458804593
X-GitHub-Login: mightybyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco Agreed, although that requires a bit more work because you have to download the tarball and replace the cabal file inside it with the one for the revision.  In practice, the lack of revision support hasn't bothered me too much yet because revisions can only make changes to metadata and that can usually be accomplished with `doJailbreak`.  There may be places where this isn't sufficient and proper revision support is needed, but it's been good enough for me thus far.
