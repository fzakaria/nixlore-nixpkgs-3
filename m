From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: restore devenv and cachix as channel blockers
Date: Wed, 30 Dec 2026 12:10:45 +0000
Message-ID: <609195.c8220418003@nixpkgs.nixlore.dev>
In-Reply-To: <609195@nixpkgs.nixlore.dev>
References: <609195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609195#issuecomment-8220418003
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since you've removed it from release blockers it broke devenv for a lot of users.

Core package isn't really defined anywhere, so we should have a discussion about the policy what is allowed to be a blocker.

I'd say 24h requirement to address issues should be fine, this was we can increase qualify of when things break.

I wonder, why are you so much against this?
