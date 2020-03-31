From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curaLulzbot: Fix build breakage around OpenMP compatibility
Date: Tue, 31 Mar 2020 17:50:19 +0000
Message-ID: <83604.c606777748@nixpkgs.nixlore.dev>
In-Reply-To: <83604@nixpkgs.nixlore.dev>
References: <83604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83604#issuecomment-606777748
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we need a backport?

Yes; this is broken on the release branch, as you can see at https://hydra.nixos.org/build/115536799

What's the process for that -- do I file a separate PR? (It's a clean cherry-pick).
