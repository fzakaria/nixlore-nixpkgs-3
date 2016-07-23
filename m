From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Static linking haskell binaries?
Date: Sat, 23 Jul 2016 23:17:19 +0000
Message-ID: <6399.c234746338@nixpkgs.nixlore.dev>
In-Reply-To: <6399@nixpkgs.nixlore.dev>
References: <6399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6399#issuecomment-234746338
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing the same issue with `ghc-7.10.3`. It looks like the `DYNAMIC_BY_DEFAULT = no` flag is missing in `pkgs/development/compilers/ghc/7.10.3.nix`. Should it be there?
