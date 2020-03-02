From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] python: add pythonRemoveTestsDirHook
Date: Mon, 02 Mar 2020 17:17:50 +0000
Message-ID: <81538.c593514046@nixpkgs.nixlore.dev>
In-Reply-To: <81538@nixpkgs.nixlore.dev>
References: <81538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81538#issuecomment-593514046
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this does solve the related issue:

```
[09:15:33] jon@jon-desktop /home/jon/projects/nixpkgs (avoid-test-dir)
$ nix-shell -p "with import ./. {}; python38.withPackages(ps: with ps; [poetry])"

[nix-shell:/home/jon/projects/nixpkgs]$
```
