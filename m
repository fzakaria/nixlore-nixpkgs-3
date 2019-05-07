From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vault: add ui
Date: Tue, 07 May 2019 13:17:37 +0000
Message-ID: <42614.c490075245@nixpkgs.nixlore.dev>
In-Reply-To: <42614@nixpkgs.nixlore.dev>
References: <42614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42614#issuecomment-490075245
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our current solution is https://github.com/obfusk/nix-vault-with-ui, which uses the hashes from yarn.lock to build the UI in the nix sandbox.
