From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Sun, 25 Aug 2019 16:24:18 +0000
Message-ID: <66822.c524643277@nixpkgs.nixlore.dev>
In-Reply-To: <66822@nixpkgs.nixlore.dev>
References: <66822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66822#issuecomment-524643277
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relatively a lot of remaining [build regressions since master](https://hydra.nixos.org/eval/1538653?compare=1538611#tabs-now-fail) are due to some python packages.  Otherwise the qtbase problem (above) still holds, and several Qt apps won't build (probably easy, details in the same thread).
