From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: fix on darwin
Date: Tue, 18 Jun 2013 06:22:28 +0000
Message-ID: <644.c19593106@nixpkgs.nixlore.dev>
In-Reply-To: <644@nixpkgs.nixlore.dev>
References: <644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/644#issuecomment-19593106
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks.
BTW, some time ago in x-updates I defined here the `flattenInclude` attribute to fix the include-path problems like you were solving, but from the other side. It's used e.g. for `pkgs/development/libraries/pixman/default.nix:  postInstall = glib.flattenInclude;`.
