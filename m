From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add coreutils-prefixed to install coreutils as gls, ggrep, etc.
Date: Fri, 04 Dec 2015 08:05:03 +0000
Message-ID: <11421.c161904250@nixpkgs.nixlore.dev>
In-Reply-To: <11421@nixpkgs.nixlore.dev>
References: <11421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11421#issuecomment-161904250
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ysangkok: when using nix, you typically don't see stuff that you didn't ask for explicitly, e.g. `stdenv` isn't put on `$PATH`.
