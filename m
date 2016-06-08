From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadowsocks-libev: 2.4.6 -> 2.4.7
Date: Wed, 08 Jun 2016 06:14:03 +0000
Message-ID: <15951.c224498600@nixpkgs.nixlore.dev>
In-Reply-To: <15951@nixpkgs.nixlore.dev>
References: <15951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15951#issuecomment-224498600
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to fix the error by using the `clangStdenv` build environment, is it acceptable to use `clang` in nixos?

I also added an option to use system shared libraries by default.
