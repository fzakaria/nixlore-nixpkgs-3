From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libevent Remove python dependency
Date: Fri, 01 Jul 2016 10:55:17 +0000
Message-ID: <8257.c229918616@nixpkgs.nixlore.dev>
In-Reply-To: <8257@nixpkgs.nixlore.dev>
References: <8257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8257#issuecomment-229918616
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If in general you don't use Python here, then setting it to `null` seems to make sense to me if this indeed would reduce the closure size. But don't add a second package if one can simply override it.

I'm closing this now.
