From: "PeterWang-dev" <PeterWang-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLD linker does not have required nixpkgs wrapper script and flags
Date: Wed, 18 Jun 2025 06:25:37 +0000
Message-ID: <24744.c2982850606@nixpkgs.nixlore.dev>
In-Reply-To: <24744@nixpkgs.nixlore.dev>
References: <24744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24744#issuecomment-2982850606
X-GitHub-Login: PeterWang-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any chance you have a sense of what the practical the implication of this is [@PeterWang-dev](https://github.com/PeterWang-dev) ? Are newer versions of nightly rust using fenix just not usable because they won't link? Related: do you know if this also applies to oxalica's rust overlay?
> 
> Note: I'm interested, so I intend to try both toolchains and see if linking works when I have a few free minutes. I will update this post with the results

I didn't try oxalica's rust overlay. The newest fenix just not usable because it cannot get correct library path of dynamic library. It can compile, but just cannot run without specifying `LD_LIBRARY_PATH`
