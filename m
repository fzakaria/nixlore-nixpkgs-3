From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtwebengine does not build on darwin
Date: Tue, 17 Apr 2018 23:20:22 +0000
Message-ID: <36932.c382188246@nixpkgs.nixlore.dev>
In-Reply-To: <36932@nixpkgs.nixlore.dev>
References: <36932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36932#issuecomment-382188246
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is even more broken now. 

```
~/nixpkgs:nix-build ./ -A qt510.qtwebengine
error: assertion failed at /Users/matt/nixpkgs/pkgs/os-specific/linux/libcap/default.nix:2:1
(use ‘--show-trace’ to show detailed location information)
```
