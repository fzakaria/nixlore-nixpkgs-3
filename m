From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.HaTeX: jailbreak
Date: Sat, 12 Jan 2019 10:49:39 +0000
Message-ID: <53790.r191934472@nixpkgs.nixlore.dev>
In-Reply-To: <53790@nixpkgs.nixlore.dev>
References: <53790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53790#pullrequestreview-191934472
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please add that jailbreak to the ghc 6.8.x specific configure file, not into common. Other compilers don't need it.
