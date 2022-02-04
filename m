From: "tv42" <tv42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkg-config does not know any libraries.
Date: Fri, 04 Feb 2022 01:27:13 +0000
Message-ID: <64530.c1029556241@nixpkgs.nixlore.dev>
In-Reply-To: <64530@nixpkgs.nixlore.dev>
References: <64530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64530#issuecomment-1029556241
X-GitHub-Login: tv42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The command from https://github.com/NixOS/nixpkgs/issues/64530#issuecomment-509695590 does not set PKG_CONFIG_PATH:

```console
$ nix-shell -p systemd pkgconfig --run 'echo $PKG_CONFIG_PATH'

```
