From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 18.03 Zero Hydra Failures (generic + x86_64-linux)
Date: Fri, 30 Mar 2018 18:33:03 +0000
Message-ID: <36453.c377591428@nixpkgs.nixlore.dev>
In-Reply-To: <36453@nixpkgs.nixlore.dev>
References: <36453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36453#issuecomment-377591428
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ... yes, looks like hydra is somehow still caching the old failure after 3 days. hope it will sort itself out.

There's this "problem" for fixed-output derivations.  The hash didn't change, so it isn't re-attempted.
