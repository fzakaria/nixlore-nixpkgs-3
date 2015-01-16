From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-mod shouldn't pull in emacs by default
Date: Fri, 16 Jan 2015 21:30:07 +0000
Message-ID: <4561.c70325290@nixpkgs.nixlore.dev>
In-Reply-To: <4561@nixpkgs.nixlore.dev>
References: <4561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4561#issuecomment-70325290
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bluescreen303, treating build-time dependencies as almost irrelevant doesn't feel quite right. Not everyone can get binaries from Hydra -- so build-time dependencies matter to them. Even those that _can_ get binaries from Hydra frequently have to wait for cache to catch up with `master` which can take several days depending on the load, I agree that run-time dependencies matter more in the grand scheme of things, but build-time dependencies matter, too, because people frequently do have to build packages to get them installed on their machine.
