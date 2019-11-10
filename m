From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seg3d: remove
Date: Sun, 10 Nov 2019 10:18:41 +0000
Message-ID: <70774.r314601718@nixpkgs.nixlore.dev>
In-Reply-To: <70774@nixpkgs.nixlore.dev>
References: <70774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70774#pullrequestreview-314601718
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yeah, I tried updating it but they're vendoring ~15 packages that get cloned by cmake at build time and a few other impurities.
If nobody cares about it, I'll not waste my time.

Reviewed-by: JohnAZoidberg <JohnAZoidberg@users.noreply.github.com>
