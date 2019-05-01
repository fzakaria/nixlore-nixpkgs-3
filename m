From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musl: 1.1.21 -> 1.1.22
Date: Wed, 01 May 2019 02:08:34 +0000
Message-ID: <59417.c488175453@nixpkgs.nixlore.dev>
In-Reply-To: <59417@nixpkgs.nixlore.dev>
References: <59417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59417#issuecomment-488175453
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you just want something for nix, consider using `pkgsMusl.busybox-sandbox-shell` which is statically linked and doesn't use the hacks that cause this (which hopefully we can remove regardless :)).
