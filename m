From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using clang is impure
Date: Fri, 07 Apr 2017 02:27:54 +0000
Message-ID: <24697.c292405231@nixpkgs.nixlore.dev>
In-Reply-To: <24697@nixpkgs.nixlore.dev>
References: <24697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24697#issuecomment-292405231
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I think our wrapper does the right thing for `clang` because we use it as the primary compiler for everything on Darwin and it's not reaching out to anything impure. Might still be better to patch the actual binary though.
