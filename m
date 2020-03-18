From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] haskellPackages.binary-strict: 0.4.8.4 -> 0.4.8.5
Date: Wed, 18 Mar 2020 00:19:27 +0000
Message-ID: <82780.c600362363@nixpkgs.nixlore.dev>
In-Reply-To: <82780@nixpkgs.nixlore.dev>
References: <82780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82780#issuecomment-600362363
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I know that I edit hackage-packages.nix, which shouldn't be touched by hand. But I'd still propose this, as

Actually, on the release branches we are generally fine with editing the `hackage-packages.nix` file by hand, since we aren't running `hackage2nix` automatically.

So this PR should be fine.
