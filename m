From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: remove unused libgcrypt dependency
Date: Sun, 06 Dec 2026 20:03:06 +0000
Message-ID: <573710.c7463939641@nixpkgs.nixlore.dev>
In-Reply-To: <573710@nixpkgs.nixlore.dev>
References: <573710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573710#issuecomment-7463939641
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206200306.pAWbhmKBoxs4dzxhT0kpvo8gcwvyOkA_4MIeHqAJbGs@z>

Hey there, I would generally prefer to devendor libxslt again, but I guess it doesn't even matter in the context on libgcrypt, as libxslt does not include libgcrypt by default.
This would only be the case if `cryptoSupport = true` which was never set for chromium
