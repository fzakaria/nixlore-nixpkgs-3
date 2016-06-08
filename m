From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc801: fix xmobar - build without datezone
Date: Wed, 08 Jun 2016 16:10:30 +0000
Message-ID: <16010.c224641675@nixpkgs.nixlore.dev>
In-Reply-To: <16010@nixpkgs.nixlore.dev>
References: <16010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16010#issuecomment-224641675
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally speaking, I'd prefer a solution that _fixes_ the time-series package, i.e. by applying the patch referenced from https://github.com/ygale/timezone-series/issues/2.
