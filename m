From: "jslight90" <jslight90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gitlab: 11.10.8 -> 12.0.3
Date: Fri, 26 Jul 2019 20:55:35 +0000
Message-ID: <64550.c515596761@nixpkgs.nixlore.dev>
In-Reply-To: <64550@nixpkgs.nixlore.dev>
References: <64550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64550#issuecomment-515596761
X-GitHub-Login: jslight90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am unable to build Gitaly using these changes.  I receive errors that all of the hashes of the Go dependencies (specified in `gitlab/gitaly/deps.nix`) don't match.

I have tried checking out both `master` and commit `a33ddd7` and receive the same errors.
