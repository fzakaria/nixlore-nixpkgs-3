From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] ghc841: semi-automated updates
Date: Sun, 11 Mar 2018 20:28:31 +0000
Message-ID: <36781.c372146419@nixpkgs.nixlore.dev>
In-Reply-To: <36781@nixpkgs.nixlore.dev>
References: <36781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36781#issuecomment-372146419
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@deepfire, I've given you push access to https://github.com/peti/nixpkgs. The `haskell-updates` branch in that repository is updated automatically to have the latest packages from Stackage LTS 10.x and Hackage (for those packages not found in Stackage), and it's continuously built at https://hydra.nixos.org/jobset/nixpkgs/haskell-updates. If you'd like to, then you can push those kind of updates directly to that branch and have them test-built. Also, this approach avoids merge conflicts with changes I do in that branch in the mean time, like it has happened with this PR.
