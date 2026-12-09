From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-switch-cli: 5.11.3 -> 5.13.0 and fix darwin tests
Date: Wed, 09 Dec 2026 06:13:50 +0000
Message-ID: <598884.c7542241210@nixpkgs.nixlore.dev>
In-Reply-To: <598884@nixpkgs.nixlore.dev>
References: <598884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598884#issuecomment-7542241210
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209061350.mtf25-S3x11WoQAdKKz7k3KY0DEvSjc0gi6iCHXBDYg@z>

> use fetchpatch instead. That way, when the upstream merges the PR, the build would fail.

I was precisely trying to avoid this for future convenience. But if you think that's more proper then let's do it.

Also, would you be willing to co-maintain cc-switch-cli? 👀 I am migrating to opencodex at the moment, so I may use cc-switch-cli less and less in the future.
