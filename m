From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsMusl.glibc does not compile on master due to warning
Date: Thu, 30 Jan 2020 03:20:20 +0000
Message-ID: <78805.c580065826@nixpkgs.nixlore.dev>
In-Reply-To: <78805@nixpkgs.nixlore.dev>
References: <78805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78805#issuecomment-580065826
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, we just have to extend this condition to include musl:

https://github.com/NixOS/nixpkgs/blob/85a9743f135b3687281efc5881baaab8ca2a8e09/pkgs/development/libraries/glibc/default.nix#L57-L60
