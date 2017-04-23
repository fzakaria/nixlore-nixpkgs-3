From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] Add Darwin as platform to various "broken" packages that actually build
Date: Sun, 23 Apr 2017 19:51:16 +0000
Message-ID: <25066.c296483946@nixpkgs.nixlore.dev>
In-Reply-To: <25066@nixpkgs.nixlore.dev>
References: <25066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25066#issuecomment-296483946
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's only a problem for expressions that use [`pkgs.darwin`](https://github.com/NixOS/nixpkgs/pull/25066/commits/f9aca8a7504cc49386dcd32d3ff334f62fc36e3b#diff-3cbdb7c584894a24d039e5652877554bR13) as an argument. That's why it usually works.
