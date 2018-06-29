From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nautilus segfaults with deja-dup installed
Date: Fri, 29 Jun 2018 09:19:49 +0000
Message-ID: <42176.c401299283@nixpkgs.nixlore.dev>
In-Reply-To: <42176@nixpkgs.nixlore.dev>
References: <42176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42176#issuecomment-401299283
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One thing to consider is running applications from `nix-shell`, they would still need compiled schemas. Maybe we could compile them in a `shellHook`.

For installed applications, your proposal makes sense.
