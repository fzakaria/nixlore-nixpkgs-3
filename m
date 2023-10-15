From: "RaunakChhatwal" <RaunakChhatwal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC has unwanted flags
Date: Sun, 15 Oct 2023 22:15:54 +0000
Message-ID: <18995.c1763518842@nixpkgs.nixlore.dev>
In-Reply-To: <18995@nixpkgs.nixlore.dev>
References: <18995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18995#issuecomment-1763518842
X-GitHub-Login: RaunakChhatwal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is nobody mentioning the fact that it is completely and totally unacceptable that these flags are passed when the stated purpose of the wrapper is to pass include and link paths? I just lost a whole day to trying to figure out why clang is acting up! Why can't compilers work like in any other distro, with the wrapper only passing include and link nix store paths?
