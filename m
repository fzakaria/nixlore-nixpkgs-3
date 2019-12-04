From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: pytest: 5.2.4 -> 5.3.1
Date: Wed, 04 Dec 2019 14:48:14 +0000
Message-ID: <74917.c561678240@nixpkgs.nixlore.dev>
In-Reply-To: <74917@nixpkgs.nixlore.dev>
References: <74917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74917#issuecomment-561678240
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you seriously stop the complaining? Thinking one can "just" automatically update everything is extremely shortsighted. It would require setting up rules and thresholds for all packages along with extensive CI that is just not going to happen. This is a mass-rebuild, and with mass-rebuilds we need to be careful. This is a package that is *known* to cause breakage upon updates. Therefore, it warrants extra care. How that is done is in the end up to the package maintainers.

Not updating *is* an option, and is in fact often the sane one as well. Continuously updating is expensive because of the high amount of work it takes, and it is thus doubtful whether there is any net gain in doing so.
