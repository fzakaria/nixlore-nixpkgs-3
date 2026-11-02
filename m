From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python3Packages.fastmcp: 3.4.18 -> 4.1.8
Date: Mon, 02 Nov 2026 17:19:52 +0000
Message-ID: <563493.c6583563547@nixpkgs.nixlore.dev>
In-Reply-To: <563493@nixpkgs.nixlore.dev>
References: <563493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563493#issuecomment-6583563547
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261102171952.bGKRXpN9Dbz3A9YkoWJj8CYqwA3qI1DRfh9ZrF9emTw@z>

as long as this PR may need some more review time before it can get merged (is that so? not sure, but open for a bit now), should we maybe split it up into fixing fastmcp (-slim) version 3.x, which could be merged directly and would fix a bunch of packages, and then the update to fastmcp 4.x, which will be merged when reviews are done?

This way, quite a few packages will work again, right? Or am I overlooking something?
