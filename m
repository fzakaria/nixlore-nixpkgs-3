From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] coreutils: use openssl for faster *sum tools
Date: Tue, 28 Aug 2018 18:51:28 +0000
Message-ID: <44937.c416699896@nixpkgs.nixlore.dev>
In-Reply-To: <44937@nixpkgs.nixlore.dev>
References: <44937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44937#issuecomment-416699896
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Security updates and to reduce the difference of packages in the darwin stdenv vs linux is exactly why I spent a bunch of time on getting rid of openssl and libarchive in the darwin stdenv. While adding it to the stdenv build is not a major problem, I prefer the `coreutils-with-openssl` idea.
