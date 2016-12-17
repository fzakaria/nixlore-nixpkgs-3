From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add overlays mechanism to Nixpkgs.
Date: Sat, 17 Dec 2016 21:33:46 +0000
Message-ID: <21243.c267788273@nixpkgs.nixlore.dev>
In-Reply-To: <21243@nixpkgs.nixlore.dev>
References: <21243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21243#issuecomment-267788273
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I'll need to think more about the ramifications for security updates, but otherwise I'm confused by the motivation for this. To me, `mkExtensible` is one of the best parts of the fix-extends ideom, and one I hope to see used *more* widely, not less.

CC @cstrahan, who created that abstraction.
