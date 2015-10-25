From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: mariadb: MariaDB build fails with cyclic references on Darwin
Date: Sun, 25 Oct 2015 10:54:30 +0000
Message-ID: <10599.c150912044@nixpkgs.nixlore.dev>
In-Reply-To: <10599@nixpkgs.nixlore.dev>
References: <10599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10599#issuecomment-150912044
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/cc @wkennington (who has split it). It's slightly suspicious to me that there are `*.so` files on darwin, but they aren't the only matches.
