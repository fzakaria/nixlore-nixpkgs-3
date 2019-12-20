From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.Babel: Fix use of glibcLocales, skip musl tests
Date: Fri, 20 Dec 2019 02:25:05 +0000
Message-ID: <75676.c567759974@nixpkgs.nixlore.dev>
In-Reply-To: <75676@nixpkgs.nixlore.dev>
References: <75676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75676#issuecomment-567759974
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> no, on ofborg's x86-64-linux https://logs.nix.ci/?key=nixos/nixpkgs.75676&attempt_id=cd8a4609-393a-4ea0-b8b8-7c4690fca55b

I can't figure it out, even with https://github.com/NixOS/nixpkgs/pull/75676/commits/ba568027f40f38d1d758e434e715642c863571e7 ofborg still fails:

https://logs.nix.ci/?key=nixos/nixpkgs.75676&attempt_id=c6e7f153-0b71-4717-a22d-90ef340d3b66

Could anyone try to build this PR (commit ba568027f40f38d1d758e434e715642c863571e7 and its parent, each) on their NixOS and confirm if it works for them (`-A python27Packages.Babel -A python3Packages.Babel`)?
