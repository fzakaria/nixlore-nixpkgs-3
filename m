From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmake: make overriding the install path easier
Date: Mon, 17 Sep 2018 14:28:24 +0000
Message-ID: <46742.c422039413@nixpkgs.nixlore.dev>
In-Reply-To: <46742@nixpkgs.nixlore.dev>
References: <46742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46742#issuecomment-422039413
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you export before running the configure phase?

I do.

> Your workflow looks difficult, have you tried [nix-debug-shell](https://github.com/dezgeg/nix-debug-shell)?

The workflow is difficult because nixpkgs is inconsistant. I don't mind using nix-debug-shell but a README with the benefits could help.
