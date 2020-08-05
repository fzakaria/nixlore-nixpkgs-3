From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: cc-wrapper: -nostdlib doessn't mean not C++
Date: Wed, 05 Aug 2020 15:30:41 +0000
Message-ID: <85513.c669261493@nixpkgs.nixlore.dev>
In-Reply-To: <85513@nixpkgs.nixlore.dev>
References: <85513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85513#issuecomment-669261493
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh right! Because we manually do e.g. `-lc++abi` to force some odd combinations of GCC and LLVM stuff. Thanks! Now I know why this was written this way in the first place---as a crude fix around that.
