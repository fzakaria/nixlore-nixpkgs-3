From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcv-rack: Init at 0.6.2b
Date: Mon, 16 Jul 2018 12:15:11 +0000
Message-ID: <42679.c405228233@nixpkgs.nixlore.dev>
In-Reply-To: <42679@nixpkgs.nixlore.dev>
References: <42679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42679#issuecomment-405228233
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil You don't have a minimal NixOS config for xmonad on hand by chance that I can test it with VirtualBox and/or NixOps? :p

I'm really not sure what could cause that... My issue with the GL driver seems to come from building in a nix shell, i.e. without sandboxing.

With sandboxing it works. Have you tried it with sandboxing enabled and building the package via `nix-build`?
