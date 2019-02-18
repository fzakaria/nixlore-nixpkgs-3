From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Collision between system-essential packages
Date: Mon, 18 Feb 2019 15:08:59 +0000
Message-ID: <55886.c464766877@nixpkgs.nixlore.dev>
In-Reply-To: <55886@nixpkgs.nixlore.dev>
References: <55886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55886#issuecomment-464766877
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried giving coreutils a lower priority, but it doesn't seem to have made a difference for those warnings. https://github.com/mayflower/nixpkgs/commit/5d0f7b3e6a002e434a208e995a5e0986f53ad31a
