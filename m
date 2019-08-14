From: "gloaming" <gloaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzip2: 1.0.6 -> 1.0.8
Date: Wed, 14 Aug 2019 13:21:23 +0000
Message-ID: <65029.c521243003@nixpkgs.nixlore.dev>
In-Reply-To: <65029@nixpkgs.nixlore.dev>
References: <65029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65029#issuecomment-521243003
X-GitHub-Login: gloaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That said, Darwin is currently using it, hence the eval failure.

https://github.com/NixOS/nixpkgs/blob/930659b10bc7c875fd49b1cdae21a631b429c25a/pkgs/stdenv/darwin/make-bootstrap-tools.nix#L17-L18

@vcunat @domenkozar how do we test if this is still necessary?
