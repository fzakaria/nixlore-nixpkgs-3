From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/stripHash: print to stdout, not to variable
Date: Wed, 12 Oct 2016 20:17:31 +0000
Message-ID: <19324.c253326492@nixpkgs.nixlore.dev>
In-Reply-To: <19324@nixpkgs.nixlore.dev>
References: <19324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19324#issuecomment-253326492
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `stripHash` occurrence in `pkgs/stdenv/generic/setup.sh` wasn't fixed, so some packages fail to unpack now :-(
