From: "phadej" <phadej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcWithPackages wrapper does not work with ghc-8.10.1
Date: Fri, 27 Mar 2020 08:34:47 +0000
Message-ID: <79441.c604880203@nixpkgs.nixlore.dev>
In-Reply-To: <79441@nixpkgs.nixlore.dev>
References: <79441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79441#issuecomment-604880203
X-GitHub-Login: phadej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`recache` is write operation, therefore I think there's something wrong in the setup if you need to recache stuff which is (already) in `/nix/store`.

Unfortunately I cannot afford digging further in what the derivation tries to do here, and why. I just don't think this is `ghc` issue.
