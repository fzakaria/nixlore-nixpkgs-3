From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stack overflow (possible infinite recursion) depending on type of git checkout
Date: Sun, 24 Jun 2018 22:54:13 +0000
Message-ID: <42379.c399794946@nixpkgs.nixlore.dev>
In-Reply-To: <42379@nixpkgs.nixlore.dev>
References: <42379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42379#issuecomment-399794946
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the hint. After rebasing my `custom-18.03` branch ontop of the newest `nixos-18.03`, the error disappeared, so it seems to be even more fragile. I'd consider this bug too difficult to track down. Maybe someone wants to reopen this sometimes in the future.
