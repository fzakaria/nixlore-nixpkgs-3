From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stack repl can't input chinese in nixos system without --no-nix-pure
Date: Mon, 10 Dec 2018 10:14:53 +0000
Message-ID: <51818.c445762031@nixpkgs.nixlore.dev>
In-Reply-To: <51818@nixpkgs.nixlore.dev>
References: <51818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51818#issuecomment-445762031
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know almost nothing about input methods (or stack), but I believe it's implemented via passing environment variable(s) and that won't happen in "pure" mode.  I don't know if one could add exceptions somehow.
