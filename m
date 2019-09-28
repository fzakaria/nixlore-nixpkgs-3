From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenSSL should not take over "man passwd"
Date: Sat, 28 Sep 2019 19:40:25 +0000
Message-ID: <69443.c536219823@nixpkgs.nixlore.dev>
In-Reply-To: <69443@nixpkgs.nixlore.dev>
References: <69443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69443#issuecomment-536219823
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It actually looks like we already have a workaround for this! It must have stopped working at some point:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/openssl/default.nix#L78-L81
