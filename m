From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim crashes with glibc relocation error
Date: Sun, 11 Mar 2018 10:23:58 +0000
Message-ID: <36791.c372104504@nixpkgs.nixlore.dev>
In-Reply-To: <36791@nixpkgs.nixlore.dev>
References: <36791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36791#issuecomment-372104504
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could not reproduce.

```
[localhost] git log | head -n 1
commit cc4677c36ee8d880e881459ad114fd2224b3ac1c
[localhost] LD_LIBRARY_PATH=/run/opengl-driver NIX_PATH=nixpkgs=$PWD nix-shell -p vim_configurable --run vim
```
works for me
