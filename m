From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-26.11] qpdf: 12.4.2 -> 12.4.3
Date: Wed, 23 Dec 2026 07:28:58 +0000
Message-ID: <603992.c7983865534@nixpkgs.nixlore.dev>
In-Reply-To: <603992@nixpkgs.nixlore.dev>
References: <603992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603992#issuecomment-7983865534
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this PR picked atop release-26.11, pikepdf tests fail for me reliably:
> = 4 failed, 4815 passed, 53 skipped, 1 xfailed, 1 xpassed, 120 warnings in 24.08s =
