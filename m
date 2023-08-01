From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkg-config does not know any libraries.
Date: Tue, 01 Aug 2023 18:03:27 +0000
Message-ID: <64530.c1660832148@nixpkgs.nixlore.dev>
In-Reply-To: <64530@nixpkgs.nixlore.dev>
References: <64530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64530#issuecomment-1660832148
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't seem like pkg-config is picking up anything?

```
$ nix shell nixpkgs#systemd nixpkgs#pkgconfig nixpkgs#zlib -c pkg-config --list-all
[ no output ]
```
