From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pharo: 5.0 -> 6.0
Date: Fri, 30 Jun 2017 07:33:03 +0000
Message-ID: <26924.c312197068@nixpkgs.nixlore.dev>
In-Reply-To: <26924@nixpkgs.nixlore.dev>
References: <26924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26924#issuecomment-312197068
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe we should remove the build-vm-legacy.nix file, since it won't be used anymore after your changes, no?

Oops! I actually missed committing the file where it is referenced, `vms.nix`. Added in 4ed1d53. Guess I need to start paying attention to the Travis result. Had assumed the red was a false-negative.
