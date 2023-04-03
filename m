From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python packageOverrides improvements
Date: Mon, 03 Apr 2023 20:22:32 +0000
Message-ID: <87388.c1494931348@nixpkgs.nixlore.dev>
In-Reply-To: <87388@nixpkgs.nixlore.dev>
References: <87388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87388#issuecomment-1494931348
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello again, I would like to call on a decision for this.

AFAIK, composing `packageOverrides` is still a hard thing, see #223268 for latest issue with it.

If the `makeScope` helper is the way to go, could we document it and opt to close this PR (and document the idea of not going for this solution or explain why this is not necessarily a good thing)?
