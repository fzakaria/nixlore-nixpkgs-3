From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `nixos-latest` channel
Date: Sun, 21 Jan 2024 14:35:28 +0000
Message-ID: <21340.c1902653792@nixpkgs.nixlore.dev>
In-Reply-To: <21340@nixpkgs.nixlore.dev>
References: <21340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21340#issuecomment-1902653792
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If the new release contains breaking changes, this would make updates stop working -- but the old channel will have stopped getting updates anyways

This is untrue.

There is a significant period of time after the new release is out and before the previous is EOL during which both releases are supported (as in: getting security updates). Stable users are expected to upgrade to the new release in this time window.

This overlap is intentional to allow for some time to find and fix regressions, bugs and other incompatibilities which would prevent users from upgrading. We cannot and will never have a perfect release on day 1.  
Being required to specify *when* you want to upgrade to a new release is an intentional feature of stable releases, not an unintentional bug.

If your system suddenly breaking after an update at some point isn't an issue for you, might aswell use the unstable channel to get those breaking changes in smaller bites.
