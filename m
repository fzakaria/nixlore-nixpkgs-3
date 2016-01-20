From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fglrx: fix fglrx_dri.so
Date: Wed, 20 Jan 2016 19:08:27 +0000
Message-ID: <11817.c173327263@nixpkgs.nixlore.dev>
In-Reply-To: <11817@nixpkgs.nixlore.dev>
References: <11817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11817#issuecomment-173327263
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since it's a driver, you need to put whole NixOS on unstable to really test it, e.g. `sudo nixos-rebuild boot -p testing -Q`. EDIT: of course, after switching channels beforehand or adding `-I nixpkgs=/path/to/unstable/nixpkgs`.
