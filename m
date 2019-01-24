From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang_{5,6,7}: add --sysroot argument pointing to gcc toolchain prefix
Date: Thu, 24 Jan 2019 22:58:37 +0000
Message-ID: <53668.c457390417@nixpkgs.nixlore.dev>
In-Reply-To: <53668@nixpkgs.nixlore.dev>
References: <53668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53668#issuecomment-457390417
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What the closure impact for this? I would much prefer this being ```--sysroot=/homeless-shelter``` or something like that.

TBH I don't understand why this is an issue. Don't you want your compiler to look in all of the directories for libraries? They shouldn't be given priority over LDFLAGS, but they definitely should be searched.
