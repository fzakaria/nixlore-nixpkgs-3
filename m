From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lcd: add support for Logitech LCD
Date: Wed, 08 Apr 2020 12:55:08 +0000
Message-ID: <78166.c610942478@nixpkgs.nixlore.dev>
In-Reply-To: <78166@nixpkgs.nixlore.dev>
References: <78166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78166#issuecomment-610942478
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  It appears as if the patch function's url is not entirely stable.

Indeed. It's basically pointing at master in a git repository and if somebody changes anything, the checksum will change. This happens quite a lot with patches from Arch. It still beats maintaining it yourself though....
