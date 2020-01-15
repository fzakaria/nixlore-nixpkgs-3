From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross-compilation with useLLVM fails: infinite recursion encountered
Date: Wed, 15 Jan 2020 18:17:31 +0000
Message-ID: <77779.c574786242@nixpkgs.nixlore.dev>
In-Reply-To: <77779@nixpkgs.nixlore.dev>
References: <77779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77779#issuecomment-574786242
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's caused by 00a2084a409e65e9781e9792644bbf5b1b1bca5a. https://github.com/NixOS/nixpkgs/pull/77780 should fix this.
