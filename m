From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tailscale: init at 0.94-236.
Date: Sun, 19 Jan 2020 09:35:38 +0000
Message-ID: <78008.c575985145@nixpkgs.nixlore.dev>
In-Reply-To: <78008@nixpkgs.nixlore.dev>
References: <78008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78008#issuecomment-575985145
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now the package can't start in nixos, due to missing runtime dependencies. Fixing that tomorrow, but in the meantime it should still be usable from plain nix.
