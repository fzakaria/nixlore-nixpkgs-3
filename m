From: "adamscott" <adamscott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Strange newline in output of nix-env, and nix-build
Date: Wed, 28 Jun 2017 03:34:48 +0000
Message-ID: <26685.c311547523@nixpkgs.nixlore.dev>
In-Reply-To: <26685@nixpkgs.nixlore.dev>
References: <26685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26685#issuecomment-311547523
X-GitHub-Login: adamscott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann Unfortunately, I'm using both `nixUnstable` and unstable `nix-daemon` and it still does the same newlines issue for me.

``` zsh
~ ❯❯❯ nix --version
nix (Nix) 1.12pre5413_b4b1f452
~ ❯❯❯ nix-daemon --version
nix-daemon (Nix) 1.12pre5413_b4b1f452
```
