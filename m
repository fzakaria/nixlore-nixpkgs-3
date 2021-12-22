From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwrapped GCC is propagated to user environments
Date: Wed, 22 Dec 2021 22:45:05 +0000
Message-ID: <21751.c999924264@nixpkgs.nixlore.dev>
In-Reply-To: <21751@nixpkgs.nixlore.dev>
References: <21751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21751#issuecomment-999924264
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It creates both `gcc-ar` and `x86_64-unknown-linux-gcc-ar` for some reason, whereas `x86_64-unknown-linux-gcc` is just a symlink to `gcc`.
