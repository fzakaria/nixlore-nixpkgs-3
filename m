From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] qt6: fix cross for most modules
Date: Mon, 21 Dec 2026 19:23:36 +0000
Message-ID: <550761.c7923806522@nixpkgs.nixlore.dev>
In-Reply-To: <550761@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761#issuecomment-7923806522
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221192336.Nt7G5YLlv8F_cJ5ewKrCQnQDuIdaTNjPSwvmqdCyk_s@z>

I pushed some work I did with an AI. 13 commits are left from @SFrijters' work, and:

- 1 large commit that sets build flags automatically via hooks ~~and a few changes to `qtModule`~~,
- 2 smaller commits that fixes cross specific issues in `qttranslations` and `qtwebengine`.

I haven't found yet the time to test it, but it is ready for review.
