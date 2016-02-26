From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish: fix hidden dependency on ul(1) on Linux
Date: Fri, 26 Feb 2016 22:31:48 +0000
Message-ID: <13368.c189509711@nixpkgs.nixlore.dev>
In-Reply-To: <13368@nixpkgs.nixlore.dev>
References: <13368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13368#issuecomment-189509711
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is the __fish_print_help command supposed to do ? I'm getting some sort of noop:

```
$ nix-shell -p fish -p utillinuxCurses --pure --run fish
> __fish_print_help
>
```
