From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell/network: 2.6.3.4 -> 2.6.3.6 (release-18.03)
Date: Mon, 16 Jul 2018 06:21:25 +0000
Message-ID: <43549.c405157558@nixpkgs.nixlore.dev>
In-Reply-To: <43549@nixpkgs.nixlore.dev>
References: <43549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43549#issuecomment-405157558
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `hackage-packages.nix` in `master` already has `network-2.6.3.6` the next time this file gets regenerated in `release-18.03` it will also get `network-2.6.3.6`. So I think making the change in that file is less of a maintenance burden than making an override in `configuration-common.nix` because that has to be removed later. Let me know if my reasoning is flawed then I'll make an override.
