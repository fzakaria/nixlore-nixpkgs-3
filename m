From: "Kha" <Kha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use ccache with clang on Linux
Date: Sun, 02 Aug 2020 18:43:21 +0000
Message-ID: <49894.c667710098@nixpkgs.nixlore.dev>
In-Reply-To: <49894@nixpkgs.nixlore.dev>
References: <49894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49894#issuecomment-667710098
X-GitHub-Login: Kha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@glittershark As far as I can tell, this issue is resolved. Does
> ```
> overrideCC stdenv (ccacheWrapper.override { cc = clang; })
> ```
not work for you?
