From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [WIP] Add: dunst service
Date: Mon, 07 Dec 2015 18:49:14 +0000
Message-ID: <11167.c162621714@nixpkgs.nixlore.dev>
In-Reply-To: <11167@nixpkgs.nixlore.dev>
References: <11167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11167#issuecomment-162621714
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer I included your commits in my system, because a) I use dunst and b) I wanted to help you test. When I saw those failures, I bisected them back to your commits. For your convenience (and reference), I linked the current unstable channel branch + your 2 commits in my comment. The current unstable builds fine.
I saw the failures by trying to nixos-rebuild with those commits applied, but I assume that you could reproduce by just building the nixos-manual with nix-build (I don't know the command for that offhand)
