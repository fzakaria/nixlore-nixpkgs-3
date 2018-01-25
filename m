From: "gsauthof" <gsauthof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang can't find C++ header files
Date: Thu, 25 Jan 2018 20:18:56 +0000
Message-ID: <30670.c360587988@nixpkgs.nixlore.dev>
In-Reply-To: <30670@nixpkgs.nixlore.dev>
References: <30670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30670#issuecomment-360587988
X-GitHub-Login: gsauthof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill thanks for the hint, the development package situation wasn't obvious to me. And `nix-shell -p clang_5` works for me.

Is it possible to tell nix-shell to configure clang++ with libc++ instead of libcstdc++?
