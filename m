From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: locale support in nix-shell --pure
Date: Wed, 20 Dec 2017 12:31:41 +0000
Message-ID: <32848.c353051282@nixpkgs.nixlore.dev>
In-Reply-To: <32848@nixpkgs.nixlore.dev>
References: <32848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32848#issuecomment-353051282
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can add `--argstr system x86_64-darwin` if you're running the command on a different platform.
