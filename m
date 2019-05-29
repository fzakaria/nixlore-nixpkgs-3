From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] chromium: fix widevine
Date: Wed, 29 May 2019 18:33:55 +0000
Message-ID: <60833.c497057789@nixpkgs.nixlore.dev>
In-Reply-To: <60833@nixpkgs.nixlore.dev>
References: <60833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60833#issuecomment-497057789
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, doesn't look like it's possible without rebuild :/
I think this is a big dealbreaker for many people wanting to use chromium. I'd even suggest to have Hydra build it.

What do the maintainers think? Is this ok? @bendlas @ivan
