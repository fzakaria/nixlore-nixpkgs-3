From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blockbook: 0.3.2 -> 0.3.3
Date: Thu, 07 May 2020 17:39:38 +0000
Message-ID: <86957.c625398651@nixpkgs.nixlore.dev>
In-Reply-To: <86957@nixpkgs.nixlore.dev>
References: <86957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86957#issuecomment-625398651
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Upstream seems active. Have you reported this issue?

Yes, they've confirmed they're going to fix it before 1.13 runs out of support but there's no ETA. Could take weeks or a few months. Moreover, they're planning on switch to modules soon: https://github.com/trezor/blockbook/tree/gomod (this should be implemented sooner as they've already prepared the branch).

I've even sent the patch to blockbook devs but they said it's more complicated than that (will take more effort on their part).
