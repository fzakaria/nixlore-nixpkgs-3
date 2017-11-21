From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't load .so/.DLL for: /nix/store .... GLIBC_PRIVATE not defined in file libc.so.6 with link time reference)
Date: Tue, 21 Nov 2017 15:13:22 +0000
Message-ID: <31846.c346056820@nixpkgs.nixlore.dev>
In-Reply-To: <31846@nixpkgs.nixlore.dev>
References: <31846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31846#issuecomment-346056820
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is output from `stack build --nix`, which uses `nix-shell --pure` (no sandboxing)
