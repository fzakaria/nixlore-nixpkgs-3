From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchurl: add user agent
Date: Mon, 15 Aug 2016 14:36:57 +0000
Message-ID: <17757.c239818407@nixpkgs.nixlore.dev>
In-Reply-To: <17757@nixpkgs.nixlore.dev>
References: <17757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17757#issuecomment-239818407
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cleverca22 pointed out that Nix's built-in downloader already sets the UA to "Nix/<version>", so I should probably replicate that format (but still want the Nixpkgs revision). https://github.com/NixOS/nix/blob/master/src/libstore/download.cc#L138
