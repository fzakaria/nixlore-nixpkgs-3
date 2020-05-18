From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Best way to use pre-commit
Date: Mon, 18 May 2020 01:51:25 +0000
Message-ID: <88022.c629903360@nixpkgs.nixlore.dev>
In-Reply-To: <88022@nixpkgs.nixlore.dev>
References: <88022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88022#issuecomment-629903360
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, my text editor is not inside any `nix-shell`.

This perhaps isn't directly related to your issue, but a good way to solve tools having access to your Nix shell environment in general is with [direnv](https://direnv.net/), which supports Nix; many shells, editors, and other tools integrate with it. You might then also be interested in [lorri](https://github.com/target/lorri) or [nix-direnv](https://github.com/nix-community/nix-direnv) to make the direnv activation faster.
