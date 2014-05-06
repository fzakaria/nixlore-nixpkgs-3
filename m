From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Freetype 2.5.3; please comment
Date: Tue, 06 May 2014 19:52:58 +0000
Message-ID: <2546.c42350397@nixpkgs.nixlore.dev>
In-Reply-To: <2546@nixpkgs.nixlore.dev>
References: <2546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2546#issuecomment-42350397
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: enabling `-DTT_CONFIG_OPTION_SUBPIXEL_HINTING=1` (the third commit) did indeed change the way Firefox rendered fonts; before, it looked like there were no grey pixels and now everything looks smooth again.
