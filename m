From: "yochai" <yochai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: openssl / libcrypto error
Date: Sun, 12 Feb 2017 19:24:23 +0000
Message-ID: <20726.c279241504@nixpkgs.nixlore.dev>
In-Reply-To: <20726@nixpkgs.nixlore.dev>
References: <20726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20726#issuecomment-279241504
X-GitHub-Login: yochai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using nixos-unstable (17.03.git.daae1f1) I'm getting the same error on a different game

`/home/yochai/.local/share/Steam/steamapps/common/Total War WARHAMMER/bin/TotalWarhammer: relocation error: /home/yochai/.local/share/Steam/steamapps/common/Total War WARHAMMER/bin/../lib/x86_64/libcurl.so.4: symbol ENGINE_load_builtin_engines, version OPENSSL_1.0.0 not defined in file libcrypto.so.1.0.0 with link time reference
`
