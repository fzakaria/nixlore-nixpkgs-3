From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beets: Include patch or change replaygain backend
Date: Mon, 26 Oct 2015 09:50:04 +0000
Message-ID: <10376.c151083945@nixpkgs.nixlore.dev>
In-Reply-To: <10376@nixpkgs.nixlore.dev>
References: <10376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10376#issuecomment-151083945
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mhm, we have `bs1770gain` since 7ab8dde5113fb25d3bd3da2f8feb71098b1f8b6b, so it might make sense to switch to it as the default backend instead. Especially since the upstream project maintainer [tends to move away from `audiotools`](https://github.com/sampsyo/beets/issues/1342#issuecomment-86807500).
