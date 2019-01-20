From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport gitea: 1.6.3 -> 1.6.4
Date: Sun, 20 Jan 2019 11:10:52 +0000
Message-ID: <54364.c455856999@nixpkgs.nixlore.dev>
In-Reply-To: <54364@nixpkgs.nixlore.dev>
References: <54364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54364#issuecomment-455856999
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace It's been flaky on unstable in the past on aarch64, so that's not uncommon :/

https://hydra.nixos.org/job/nixpkgs/staging/gitea.aarch64-linux

But not on stable, which is weird: https://hydra.nixos.org/job/nixos/release-18.09-aarch64/nixpkgs.gitea.aarch64-linux
