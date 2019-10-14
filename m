From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meli: init at pre-alpha-0.3.2
Date: Mon, 14 Oct 2019 17:46:47 +0000
Message-ID: <69169.c541820434@nixpkgs.nixlore.dev>
In-Reply-To: <69169@nixpkgs.nixlore.dev>
References: <69169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69169#issuecomment-541820434
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The source branch *aarch64* vanished.
So I rebased the commit "meli: fix for aarch64" to [meli/51bb50abf3](https://git.meli.delivery/meli/meli/commit/51bb50abf38b4a6fc16acdb350fa3a889c6330da)

@matthiasbeyer Your commit is similar to "meli: init at pre-alpha-0.3.2", sans cargoPatches.

We might wait for the next release and thus get rid of cargoPatches and have aarch64 support?
