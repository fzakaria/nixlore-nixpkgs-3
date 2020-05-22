From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash segfaults on 20.03 when entering nix-shell using buildFHSUserEnv and 19.09 nixpkgs
Date: Fri, 22 May 2020 22:00:24 +0000
Message-ID: <85972.c632925162@nixpkgs.nixlore.dev>
In-Reply-To: <85972@nixpkgs.nixlore.dev>
References: <85972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85972#issuecomment-632925162
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be similar to #84043, except that the versions of glibc are reversed. That's probably why you get a segfault instead of a missing symbol.
