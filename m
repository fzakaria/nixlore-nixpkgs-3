From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Work on Haskell GHC wrapping.
Date: Fri, 10 Oct 2014 09:38:07 +0000
Message-ID: <4065.c58633613@nixpkgs.nixlore.dev>
In-Reply-To: <4065@nixpkgs.nixlore.dev>
References: <4065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4065#issuecomment-58633613
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti, sorry for bothering you again about my PR.
I've re-based the PR onto the current master, so that Travis CI only fails because of a timeout---at least it seems like it.
The changes should only affect the wrapping of GHC 7.8.3 for the moment. All other versions of GHC should build as before.
Would it be possible to test the changes somehow on Hydra?
Please let me know how I can help to move the PR forward to get it merged.
