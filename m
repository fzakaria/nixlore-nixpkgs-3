From: "ariutta" <ariutta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim_configurable: custom buildInputs not on PATH
Date: Mon, 11 Jun 2018 20:41:52 +0000
Message-ID: <41613.c396380157@nixpkgs.nixlore.dev>
In-Reply-To: <41613@nixpkgs.nixlore.dev>
References: <41613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41613#issuecomment-396380157
X-GitHub-Login: ariutta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general, I agree that adding dependencies to the path is bad. We want to avoid side effects.

But for `shfmt`, I'm only using it in Vim, and it's not a `python` dependency. It's clumsy to specify `shfmt` as a dependency anywhere other than the Nix expression for my custom Vim configuration.
