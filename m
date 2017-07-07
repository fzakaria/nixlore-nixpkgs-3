From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Harden stdenv in two misc ways
Date: Fri, 07 Jul 2017 16:21:33 +0000
Message-ID: <27215.c313727998@nixpkgs.nixlore.dev>
In-Reply-To: <27215@nixpkgs.nixlore.dev>
References: <27215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27215#issuecomment-313727998
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you can make it work on one platform, but not break anything on the others, that seems fine, but the way your PR is now formulated, this is not the case. 

If this PR requires a particular feature (the `-n`-flag for `local`), why not just do a feature test and write two implementations?
