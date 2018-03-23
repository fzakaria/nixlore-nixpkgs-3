From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gettext, libiconv: Make setup hook work for cross
Date: Fri, 23 Mar 2018 17:46:18 +0000
Message-ID: <37707.c375747525@nixpkgs.nixlore.dev>
In-Reply-To: <37707@nixpkgs.nixlore.dev>
References: <37707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37707#issuecomment-375747525
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37707&attempt_id=e74b4ef4-3e7f-4eca-bac8-69950f3d4a3f)

Attempted: gettext, libiconv

Partial log (click to expand)
```
these derivations will be built:
  /nix/store/6zpfbqal2ph3905g615dfz52inc2887v-stdenv-linux.drv
  /nix/store/5774hh8l25l4v31kkvz77lpzdzyd1baa-glibc-iconv-2.27.drv
building path(s) ‘/nix/store/zx2f91p6cihy2yk1ywkg33jnyiagfnlr-stdenv-linux’
building path(s) ‘/nix/store/rk71nxcvkrlr1bavp7zic074w5blzc9i-glibc-iconv-2.27’
'/nix/store/rk71nxcvkrlr1bavp7zic074w5blzc9i-glibc-iconv-2.27/include/iconv.h' -> '/nix/store/lb3kkvyylnbcxn5jad9i11szxlhkpkjq-glibc-2.27-dev/include/iconv.h'
/nix/store/biv22ang6z5yviggwb0v2yydvsf82mgc-gettext-0.19.8
/nix/store/rk71nxcvkrlr1bavp7zic074w5blzc9i-glibc-iconv-2.27
```
