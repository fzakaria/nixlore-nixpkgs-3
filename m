From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lua: merge lua5.X interpreters
Date: Wed, 22 May 2019 11:59:16 +0000
Message-ID: <59919.c494772200@nixpkgs.nixlore.dev>
In-Reply-To: <59919@nixpkgs.nixlore.dev>
References: <59919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59919#issuecomment-494772200
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto I'm not sure if I understand the problem. lua 5.2 pkgconfig did say `-llua` before and after 672c3c1, so this can't be the reason for the build to fail.

The `ultrastardx` package is already at the latest release, and there seem to be no lua-related changes in the diff.
