From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim broken by recent (stdenv?) refactoring in master
Date: Sat, 23 Nov 2019 00:39:25 +0000
Message-ID: <73887.c557744863@nixpkgs.nixlore.dev>
In-Reply-To: <73887@nixpkgs.nixlore.dev>
References: <73887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73887#issuecomment-557744863
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is from

https://github.com/NixOS/nixpkgs/blob/9d3911f806034197bb7ace586cc3696ffce7f447/pkgs/stdenv/generic/setup.sh#L574-L578

which breaks this manual sourcing of setup hooks

https://github.com/NixOS/nixpkgs/blob/9d3911f806034197bb7ace586cc3696ffce7f447/pkgs/development/interpreters/lua-5/wrapper.nix#L23-L27

I say this is a good thing! We should make those proper dependencies. I will fix shortly.
