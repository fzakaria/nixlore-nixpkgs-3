From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/forgejo: cannot enable the dump service without its timer
Date: Tue, 29 Dec 2026 20:41:31 +0000
Message-ID: <598118.c8199235890@nixpkgs.nixlore.dev>
In-Reply-To: <598118@nixpkgs.nixlore.dev>
References: <598118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598118#issuecomment-8199235890
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`services.forgejo.dump` has been removed in #609009. But even on NixOS 26.11 you probably shouldn't use `restic` to back up the result of `forgejo dump`. Please use `restic` directly. See <https://wiki.nixos.org/wiki/Forgejo?#Backups>.
