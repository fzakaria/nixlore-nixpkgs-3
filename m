From: "friedow" <friedow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] vue-language-server: 3.3.14 -> 3.4.4, remove pnpm_11.27.0 pin, fix build
Date: Sat, 26 Dec 2026 11:32:40 +0000
Message-ID: <607459.r6514122006@nixpkgs.nixlore.dev>
In-Reply-To: <607459@nixpkgs.nixlore.dev>
References: <607459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607459#pullrequestreview-6514122006
X-GitHub-Login: friedow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226113240.YhyU4dPr5BwjTPHgY1PbGBntgd-_JCvGyFEYFBuAOS4@z>

Changes requested.

We can revert the pnpm pin, but lets do this seperate of the package update. I'll merge https://github.com/NixOS/nixpkgs/pull/599072 to update the package then you can rebase the pnpm pin revert.
