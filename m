From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell MacOSX git checkout
Date: Sat, 23 Dec 2017 14:07:24 +0000
Message-ID: <32981.c353727860@nixpkgs.nixlore.dev>
In-Reply-To: <32981@nixpkgs.nixlore.dev>
References: <32981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32981#issuecomment-353727860
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have cacert installed in the default profile? I'm pretty sure openssl looks for `/nix/var/nix/profiles/default/etc/ssl/certs/ca-bundle.crt` if non of the variables are set.
Strangely it works for me even tho that doesn't exist on my machine.
