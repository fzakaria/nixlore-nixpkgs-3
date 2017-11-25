From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: Move devhelp books to outputDevdoc
Date: Sat, 25 Nov 2017 07:08:51 +0000
Message-ID: <31987.c346923551@nixpkgs.nixlore.dev>
In-Reply-To: <31987@nixpkgs.nixlore.dev>
References: <31987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31987#issuecomment-346923551
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've refreshed `nix-index` before querying, but `nix-locate` did not list `vala_0_32`, don't know why.

@orivej: the directory is there on master.  If you don't define an output for dev docs, they get removed by default.  EDIT: could that be the reason?
