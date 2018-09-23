From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot update system
Date: Sun, 23 Sep 2018 08:32:57 +0000
Message-ID: <47199.c423800596@nixpkgs.nixlore.dev>
In-Reply-To: <47199@nixpkgs.nixlore.dev>
References: <47199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47199#issuecomment-423800596
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it looks like your Nix database is corrupted. You should first make a copy of `/nix/var/nix/db/db.sqlite`. Then `man nix-store` and look into the `nix-store --verify --repair` option.
