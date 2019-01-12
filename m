From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.wl-pprint-extras: jailbreak
Date: Sat, 12 Jan 2019 10:48:56 +0000
Message-ID: <53789.r191934465@nixpkgs.nixlore.dev>
In-Reply-To: <53789@nixpkgs.nixlore.dev>
References: <53789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53789#pullrequestreview-191934465
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please add that jailbreak to the ghc-8.6.x configuration file, not into `common`. Other compilers don't need it.
