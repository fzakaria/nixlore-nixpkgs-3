From: "dingxiangfei2009" <dingxiangfei2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dockerTools: use closureInfo to load hashes and closure sizes into the Nix DB
Date: Mon, 29 Oct 2018 06:21:53 +0000
Message-ID: <46592.c433800052@nixpkgs.nixlore.dev>
In-Reply-To: <46592@nixpkgs.nixlore.dev>
References: <46592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46592#issuecomment-433800052
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc @nlewo When are we moving towards 2.0?

Also, if this PR is going to break some build, can we have a statistics on how many users are affected? If the proportion is low, we can still move to 2.0 while the affected users can pin their `nixpkgs` to the older revisions.

Notice that `dockerTools` is using the new `nix` toolchain anyway, switching from `nixUnstable` to `nix` which is 2.0+ at this point of time.
