From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: Add qtnetworkauth submodule
Date: Sat, 11 Nov 2017 14:48:26 +0000
Message-ID: <28480.c343670222@nixpkgs.nixlore.dev>
In-Reply-To: <28480@nixpkgs.nixlore.dev>
References: <28480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28480#issuecomment-343670222
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-env --file . -qa
error: anonymous function at pkgs/development/libraries/qt-5/5.9/qtnetworkauth.nix:1:1 called without required argument ‘qtSubmodule’, at lib/customisation.nix:74:12
```
