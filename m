From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: After upgrading to (preview) NixOS 18.03, nix-repl fails
Date: Sat, 31 Mar 2018 06:14:19 +0000
Message-ID: <38137.c377669649@nixpkgs.nixlore.dev>
In-Reply-To: <38137@nixpkgs.nixlore.dev>
References: <38137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38137#issuecomment-377669649
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is expected and is due to upgrading Nix to 2.0 -- the NIX_REMOTE variable is no longer needed.

Nix also now has a repl builtin-- you can access it with `nix repl`.

Since `nix-repl` was merged into Nix proper, I'm not sure there's reason to worry about the old `nix-repl`?
