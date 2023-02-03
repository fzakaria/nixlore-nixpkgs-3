From: "rumpelsepp" <rumpelsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl warning: setting locale failed
Date: Fri, 03 Feb 2023 17:16:55 +0000
Message-ID: <8398.c1416167751@nixpkgs.nixlore.dev>
In-Reply-To: <8398@nixpkgs.nixlore.dev>
References: <8398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8398#issuecomment-1416167751
X-GitHub-Login: rumpelsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I somehow fixed it with this: https://github.com/rumpelsepp/nixos-hosts/blob/7099bb2f59363d5e6fc6453199ab2b73fdba0ccf/hosts/kronos/configuration.nix#L79-L95

Found by trial and error…
