From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ldWrapper tries to call non-existent binary when cross compiling
Date: Sat, 06 Feb 2016 13:13:57 +0000
Message-ID: <11834.c180763770@nixpkgs.nixlore.dev>
In-Reply-To: <11834@nixpkgs.nixlore.dev>
References: <11834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11834#issuecomment-180763770
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the erroneous line https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/cc-wrapper/default.nix#L160

It seems as though gcc has https://github.com/NixOS/nixpkgs/tree/master/pkgs/build-support/gcc-cross-wrapper but there's nothing similar for clang.
