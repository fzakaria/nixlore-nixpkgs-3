From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx's enableACME fails because of ACMEv1 EOL
Date: Sat, 12 Oct 2019 11:39:30 +0000
Message-ID: <70966.c541316778@nixpkgs.nixlore.dev>
In-Reply-To: <70966@nixpkgs.nixlore.dev>
References: <70966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70966#issuecomment-541316778
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, bumping `simpl_le` to a version supporting v2 should work.

However, I'm a bit confused about [`0.15.1`](https://github.com/zenhack/simp_le#0151-upcoming) - this will probably include https://github.com/zenhack/simp_le/commit/cf0f006e0862ceea9e9259bd44a6382864db984f - We should probably wait for that `0.15.1` release (and maybe poke about it).
