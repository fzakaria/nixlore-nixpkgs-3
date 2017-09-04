From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: building GHC with nix-shell errors on macOS 10.12
Date: Mon, 04 Sep 2017 20:34:31 +0000
Message-ID: <28997.c327025121@nixpkgs.nixlore.dev>
In-Reply-To: <28997@nixpkgs.nixlore.dev>
References: <28997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28997#issuecomment-327025121
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: `nix-shell -A` often doesn't reproduce the build exactly.  Quite some things may be different, e.g. there's no sandboxing and especially without `--pure` the package can "see too much".
