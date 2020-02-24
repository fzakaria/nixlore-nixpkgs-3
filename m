From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl_1_0_2: mark as insecure; fixes #77503 (kinda)
Date: Mon, 24 Feb 2020 21:40:49 +0000
Message-ID: <80746.c590562561@nixpkgs.nixlore.dev>
In-Reply-To: <80746@nixpkgs.nixlore.dev>
References: <80746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80746#issuecomment-590562561
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need to fix gnome's evolution, it seems it fails on `spamassasin`.

I believe something in perlPackages uses it https://github.com/NixOS/nixpkgs/blob/692571b74204d52ad503646bfcab0cf3e745966c/pkgs/servers/mail/spamassassin/default.nix#L12. But I'm not sure how determine what. cc @jtojnar
