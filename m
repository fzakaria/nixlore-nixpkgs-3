From: "supermarin" <supermarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/acme: force-renewing certificates is unreasonably difficult
Date: Sun, 06 Dec 2020 11:35:24 +0000
Message-ID: <81634.c739490014@nixpkgs.nixlore.dev>
In-Reply-To: <81634@nixpkgs.nixlore.dev>
References: <81634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81634#issuecomment-739490014
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pkern just for quickly unblocking, `rm -rf /var/lib/acme*` and `nixos-rebuild` should get you going
