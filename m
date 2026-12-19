From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bold: 0.2.0 -> 0.2.0-unstable-2025-07-22
Date: Sat, 19 Dec 2026 17:27:47 +0000
Message-ID: <604323.r6425183320@nixpkgs.nixlore.dev>
In-Reply-To: <604323@nixpkgs.nixlore.dev>
References: <604323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604323#pullrequestreview-6425183320
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

bold diff looks fine to me and builds fine, thanks! i'd appreciate sign-off from @RossComputerGuy on the `fetchDeps` changes but it makes sense to me, personally. (i do wonder if it should be implemented with `extendMkDerivation` or something so we don't have to add in support for the different pieces manually, but that's a much larger, separate change)

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
