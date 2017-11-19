From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: In a nix-shell, ghc should ignore user-installed packages that conflict with nix-installed packages
Date: Sun, 19 Nov 2017 12:01:04 +0000
Message-ID: <31674.c345511232@nixpkgs.nixlore.dev>
In-Reply-To: <31674@nixpkgs.nixlore.dev>
References: <31674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31674#issuecomment-345511232
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What specific education would you give here, anyway? 

Users must understand that library packages they install outside of a sandbox will be visible to all builds run with ghc.
