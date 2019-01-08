From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang_{5,6,7}: add --sysroot argument pointing to gcc toolchain prefix
Date: Tue, 08 Jan 2019 21:51:20 +0000
Message-ID: <53668.c452464841@nixpkgs.nixlore.dev>
In-Reply-To: <53668@nixpkgs.nixlore.dev>
References: <53668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53668#issuecomment-452464841
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we just set sysroot to empty? Otherwise we have to be careful of not propagating a dependcy on gcc.
