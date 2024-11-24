From: "sorokin" <sorokin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: missing commands: gcov, gcc-ar, gcc-ranlib and others
Date: Sun, 24 Nov 2024 09:42:47 +0000
Message-ID: <86272.c2495893075@nixpkgs.nixlore.dev>
In-Reply-To: <86272@nixpkgs.nixlore.dev>
References: <86272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86272#issuecomment-2495893075
X-GitHub-Login: sorokin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What to do if these are not available at all, i.e. GCC has been installed that way?

Even when there is no symlinks the binaries from `${targetPrefix}` still can be found in `/nix/store`. You can access the binary by using full path `/nix/store/.../gcov`.

At least this was the case two years ago, when I filed this issue.
