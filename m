From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vaultwarden: 1.37.5 -> 1.38.0
Date: Sun, 20 Dec 2026 21:53:52 +0000
Message-ID: <605225.c7895284705@nixpkgs.nixlore.dev>
In-Reply-To: <605225@nixpkgs.nixlore.dev>
References: <605225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605225#issuecomment-7895284705
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the Upgrade Notes section of their changelog also mentions a change to `ENFORCE_SINGLE_ORG_WITH_RESET_PW_POLICY`, which maybe should go into the nixpkgs release notes.

Since we'll have to backport the PR anyway, I don't think mentioning this in the release notes makes too much sense.
