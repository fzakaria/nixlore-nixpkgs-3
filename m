From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php package does not consider anymore /etc/php.d/xxx.ini
Date: Thu, 28 May 2020 07:26:19 +0000
Message-ID: <89011.c635162189@nixpkgs.nixlore.dev>
In-Reply-To: <89011@nixpkgs.nixlore.dev>
References: <89011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89011#issuecomment-635162189
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually didn't know that the old `php` derivation was impure in this sense.

But if it was, it was bad I'd say. And I'm happy that we fixed that.

But since it was impure before and is pure now we should probably add a mention for that in the release notes for 20.09.
