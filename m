From: "wirew0rm" <wirew0rm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KiCAD 5 missing modules
Date: Fri, 08 Feb 2019 14:32:09 +0000
Message-ID: <49089.c461821069@nixpkgs.nixlore.dev>
In-Reply-To: <49089@nixpkgs.nixlore.dev>
References: <49089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49089#issuecomment-461821069
X-GitHub-Login: wirew0rm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The library is also supposed to be at `/nix/store/v6lx1n4ilkkh33ym55avkj7wz665lkh9-kicad-5.0.2/share/kicad/library` which does not exist while `KICAD_SYMBOL_DIR` points to it.
