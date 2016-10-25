From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add libcxxStdenv attribute to recent llvm package sets
Date: Tue, 25 Oct 2016 14:34:28 +0000
Message-ID: <19859.c256052550@nixpkgs.nixlore.dev>
In-Reply-To: <19859@nixpkgs.nixlore.dev>
References: <19859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19859#issuecomment-256052550
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy I think we just do it via `extraBuildInputs` on the stdenv. Perhaps I should switch to the `extraPackages` approach you use here.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/darwin/default.nix#L280-L290
