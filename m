From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cjdns: bump
Date: Sun, 06 Apr 2014 11:06:55 +0000
Message-ID: <2141.c39664711@nixpkgs.nixlore.dev>
In-Reply-To: <2141@nixpkgs.nixlore.dev>
References: <2141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2141#issuecomment-39664711
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails with:

> /nix/store/32vmwx0y9z3698v1rc1xcsl296w08ldd-builder.sh: ./do: /usr/bin/env: bad interpreter: No such file or directory

When run inside a chroot.
