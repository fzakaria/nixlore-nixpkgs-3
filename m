From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cjdns: bumped, build system is now nodejs based
Date: Sun, 23 Mar 2014 01:50:36 +0000
Message-ID: <2004.c38370510@nixpkgs.nixlore.dev>
In-Reply-To: <2004@nixpkgs.nixlore.dev>
References: <2004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2004#issuecomment-38370510
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build fails with

> /nix/store/gbw3v43iqpdzk8khhyqb2s1yp878a602-builder.sh: ./do: /usr/bin/env: bad interpreter: No such file or directory

when using chroot builds.
