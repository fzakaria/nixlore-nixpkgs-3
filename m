From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkg: nixos-rebuild writing to file: No space left on device
Date: Fri, 08 Jan 2016 16:53:51 +0000
Message-ID: <12241.c170053849@nixpkgs.nixlore.dev>
In-Reply-To: <12241@nixpkgs.nixlore.dev>
References: <12241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12241#issuecomment-170053849
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seem surprising to me. What would you expect to happen? The 397M free could be because Nix deletes derivations that failed to build.
