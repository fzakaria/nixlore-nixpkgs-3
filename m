From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asc-key-to-qr-code-gif: init at 20180613
Date: Wed, 13 Jun 2018 14:07:28 +0000
Message-ID: <41893.c396950178@nixpkgs.nixlore.dev>
In-Reply-To: <41893@nixpkgs.nixlore.dev>
References: <41893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41893#issuecomment-396950178
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@asymmetric How are you testing it? Maybe you already have qrencode on your path. Can you try running it with `nix-shell --pure -p asc-key-to-qr-code-gif`?

You could try using `nix why-depends` to see what's up with the dependencies.

You can control exactly which phases run by using the `phases` attribute: https://nixos.org/nixpkgs/manual/#ssec-controlling-phases
