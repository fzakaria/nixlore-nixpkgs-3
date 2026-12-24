From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quantlib: 1.44 -> 1.44.1
Date: Thu, 24 Dec 2026 21:59:46 +0000
Message-ID: <605840.r6501446256@nixpkgs.nixlore.dev>
In-Reply-To: <605840@nixpkgs.nixlore.dev>
References: <605840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605840#pullrequestreview-6501446256
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built on Linux (both architectures). Couldn't check Darwin, because builders are scarce. RPackages.RQuantlib is fine too. Hasquant fails to build, but it does so on current unstable too.

All in all its a small bugfix patch. Let's go.

Reviewed-by: Kupac <Kupac@users.noreply.github.com>
