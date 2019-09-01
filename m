From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redis: disable transparent huge pages (TLP) before starting Redis
Date: Sun, 01 Sep 2019 12:14:17 +0000
Message-ID: <67768.c526913902@nixpkgs.nixlore.dev>
In-Reply-To: <67768@nixpkgs.nixlore.dev>
References: <67768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67768#issuecomment-526913902
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd really have preferred to have seen the fixes added inside the PR.

Adding more commits disconnected to the PR makes things much less understandable, especially if pushed to master without a reference in the commit message.

I added the small cosmetic changes, and included the release notes changes into https://github.com/NixOS/nixpkgs/pull/67845.
