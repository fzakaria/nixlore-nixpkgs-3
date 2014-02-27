From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc-2.18 should not look up /etc/ld.so.preload
Date: Thu, 27 Feb 2014 10:06:41 +0000
Message-ID: <1788.c36227243@nixpkgs.nixlore.dev>
In-Reply-To: <1788@nixpkgs.nixlore.dev>
References: <1788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1788#issuecomment-36227243
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about using something like /etc/ld-nix.so.preload? Using PREFIX/etc/... is kind of pointless because that file doesn't exist.
