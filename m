From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mariadb-10.1.9 won't install because of conflicting mysql_config binaries
Date: Thu, 02 Jun 2016 13:25:28 +0000
Message-ID: <12072.c223290346@nixpkgs.nixlore.dev>
In-Reply-To: <12072@nixpkgs.nixlore.dev>
References: <12072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12072#issuecomment-223290346
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-env -f . -iA mariadb` works for me now. I think it's because of https://github.com/NixOS/nix/pull/815.

Note: this problem was there long before merging the closure-size branch.
