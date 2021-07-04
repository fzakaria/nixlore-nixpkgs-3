From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghc: support musl-native!
Date: Sun, 04 Jul 2021 03:00:41 +0000
Message-ID: <43369.c873505067@nixpkgs.nixlore.dev>
In-Reply-To: <43369@nixpkgs.nixlore.dev>
References: <43369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43369#issuecomment-873505067
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill I suspect that your approach here exploitet some accidental ABI compatibility between musl and glibc, and that with the change linked in #118731 (commit in musl `v1.2.2`), this ABI compatibility is no longer given.

But you know these topics much better than me, so some review of this suspicion would be appreciated :)
