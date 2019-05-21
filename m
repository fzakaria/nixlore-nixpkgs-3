From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash 5 & nix-info: unrecognized flag '-m'
Date: Tue, 21 May 2019 01:54:18 +0000
Message-ID: <61777.c494209730@nixpkgs.nixlore.dev>
In-Reply-To: <61777@nixpkgs.nixlore.dev>
References: <61777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61777#issuecomment-494209730
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not getting this on linux:

```
mjbauer95@penguin:~ $ nix build nixpkgs.bashInteractive_5
mjbauer95@penguin:~ $ ./result/bin/bash
mjbauer95@penguin:~$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 4.19.34-04457-g5b63d4390e96, Debian GNU/Linux, 9 (stretch)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(mjbauer95): `"nixpkgs-19.09pre180301.650a295621b"`
 - nixpkgs: `/home/mjbauer95/.nix-defexpr/channels/nixpkgs`
mjbauer95@penguin:~$ echo $BASH_VERSION
5.0.7(1)-release
```
