From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Referencing a package from config.nix seems to imply a different stdenv
Date: Tue, 06 May 2014 00:50:16 +0000
Message-ID: <2530.c42257722@nixpkgs.nixlore.dev>
In-Reply-To: <2530@nixpkgs.nixlore.dev>
References: <2530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2530#issuecomment-42257722
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
hermes:~ $ env | grep NIX
NIX_CONF_DIR=/Users/johnw/.nix
NIX_PATH=nixpkgs=/Users/johnw/Projects/nixpkgs:/nix/var/nix/profiles/per-user/johnw/channels/nixpkgs:nixpkgs=/Users/johnw/.nix-defexpr/channels/nixpkgs
hermes:~ $ ls -ld ~/.nix-defexpr
drwxr-xr-x 3 johnw staff 102 Apr 24 00:44 /Users/johnw/.nix-defexpr
hermes:~ $ ls -ld ~/.nix-defexpr/*
lrwxr-xr-x 1 johnw staff 24 Apr 23 23:48 /Users/johnw/.nix-defexpr/nixpkgs -> /Users/johnw/src/nixpkgs
```
