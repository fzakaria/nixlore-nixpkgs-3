From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] full nixos inside docker
Date: Mon, 25 Aug 2014 16:10:55 +0000
Message-ID: <3779.c53285568@nixpkgs.nixlore.dev>
In-Reply-To: <3779@nixpkgs.nixlore.dev>
References: <3779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3779#issuecomment-53285568
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works perfectly, even on ubuntu+nix by installing docker from nixpkgs master. I suggest to use /init instead of /bin/init to not have init in PATH.
