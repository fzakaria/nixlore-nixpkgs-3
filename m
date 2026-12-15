From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype-cli: 0.4.0 -> 0.5.4
Date: Tue, 15 Dec 2026 18:49:52 +0000
Message-ID: <584013.c7746084967@nixpkgs.nixlore.dev>
In-Reply-To: <584013@nixpkgs.nixlore.dev>
References: <584013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584013#issuecomment-7746084967
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215184952.i25WzN7VXTyXnA3DiDgxxRLEwcrNz1CtHMBdM6GdsZo@z>

Ah, sorry. I forgot to respond. We can mark the package as broken on aarch64-darwin for the time being (the `broken` field in `meta` attrset). We can then work on fixing this in our own time.
