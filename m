From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Work on Haskell GHC wrapping.
Date: Fri, 10 Oct 2014 16:43:16 +0000
Message-ID: <4455.c58682057@nixpkgs.nixlore.dev>
In-Reply-To: <4455@nixpkgs.nixlore.dev>
References: <4455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4455#issuecomment-58682057
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti, thanks for the feedback! I will break the PR into smaller pieces.
Concerning the use of the builder for different compilers. What would you suggest? What do you think can sensibly be shared between different compilers, and what should be separated?
Maybe @ryantrinkle and @cstrahan are interested in that discussion as well as they are working on the integration of GHCJS, and I built up on their infrastructure.
