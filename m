From: "mucaho" <mucaho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Visual Studio Code editor
Date: Thu, 28 Apr 2016 21:27:44 +0000
Message-ID: <14354.c215568046@nixpkgs.nixlore.dev>
In-Reply-To: <14354@nixpkgs.nixlore.dev>
References: <14354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14354#issuecomment-215568046
X-GitHub-Login: mucaho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to combined effort (#14891), `vscode-1.0.0` should work now.
Assuming you have a `nixpkgs` channel setup which tracks the [`nixpkgs-unstable` channel](https://nixos.org/channels/nixpkgs-unstable/), and you have `{ allowUnfree = true; }` inside your `.nixpkgs/config.nix`, you can install it via `nix-env -iA nixpkgs.vscode`.
