From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README: prefer fetchpatch unless git metadata is needed
Date: Tue, 15 Dec 2026 01:48:34 +0000
Message-ID: <602592.r6342894712@nixpkgs.nixlore.dev>
In-Reply-To: <602592@nixpkgs.nixlore.dev>
References: <602592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602592#pullrequestreview-6342894712
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

agreed. while `fetchpatch` has its own issues, we think the ways it fails are much more likely to be noticed immediately/while authoring a change, while `fetchpatch2`'s footguns are much more subtle and tend to show up only after time or with human linting. we prefer `fetchpatch`'s failure modes.

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
