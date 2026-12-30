From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnutls: remove nettle propagation
Date: Wed, 30 Dec 2026 09:39:32 +0000
Message-ID: <609016.c8216718987@nixpkgs.nixlore.dev>
In-Reply-To: <609016@nixpkgs.nixlore.dev>
References: <609016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609016#issuecomment-8216718987
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230093932.g98NGCwNfcVjEbbOE9WWbis5Swj20sJ-XqVhyI0eEIo@z>

Not sure if there is a good way to detect any breakages by that PR, I would be fine in fixing them.
I also added nettle to inadyn, as we already know that it will break.
