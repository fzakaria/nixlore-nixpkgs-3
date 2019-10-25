From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerline-rs: 0.1.9 -> 0.2.0
Date: Fri, 25 Oct 2019 12:58:16 +0000
Message-ID: <71976.c546343163@nixpkgs.nixlore.dev>
In-Reply-To: <71976@nixpkgs.nixlore.dev>
References: <71976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71976#issuecomment-546343163
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange. I'm getting the following error on both you branch and your branch+master
```
error: while evaluating 'callPackageWith' at /home/rasen/prg/nixpkgs/lib/customisation.nix:117:35, called from /home/rasen/prg/nixpkgs/pkgs/top-level/all-packages.nix:17257:18:
while evaluating 'makeOverridable' at /home/rasen/prg/nixpkgs/lib/customisation.nix:67:24, called from /home/rasen/prg/nixpkgs/lib/customisation.nix:121:8:
while evaluating anonymous function at /home/rasen/prg/nixpkgs/pkgs/tools/misc/powerline-rs/default.nix:1:1, called from /home/rasen/prg/nixpkgs/lib/customisation.nix:69:16:
while evaluating 'callPackageWith' at /home/rasen/prg/nixpkgs/lib/customisation.nix:117:35, called from /home/rasen/prg/nixpkgs/pkgs/tools/misc/powerline-rs/default.nix:7:13:
while evaluating 'makeOverridable' at /home/rasen/prg/nixpkgs/lib/customisation.nix:67:24, called from /home/rasen/prg/nixpkgs/lib/customisation.nix:121:8:
cannot import '/nix/store/gd1z521yinjik7lbkm5z53ggz5g5jis3-source', since path '/nix/store/q4vr5gridmdnwa1bx8k98d7hhvfwn4y6-source.drv' is not valid, at /home/rasen/prg/nixpkgs/lib/customisation.nix:119:45
```
