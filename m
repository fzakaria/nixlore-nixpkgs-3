From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add --ext option to nix-prefetch-zip
Date: Sun, 19 Jul 2015 20:33:54 +0000
Message-ID: <8576.c122702002@nixpkgs.nixlore.dev>
In-Reply-To: <8576@nixpkgs.nixlore.dev>
References: <8576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8576#issuecomment-122702002
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To have the context from IRC (and so I don't forget it):
Actually, `fetchzip` won't remove the extension by itself, right? However, it takes `name` argument to override the whole name, so that's why `nix-prefetch-zip` also does. (The point is you need exactly same resulting name for both.)
