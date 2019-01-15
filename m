From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pyvcd: init at 0.1.4
Date: Tue, 15 Jan 2019 08:28:59 +0000
Message-ID: <53947.c454306613@nixpkgs.nixlore.dev>
In-Reply-To: <53947@nixpkgs.nixlore.dev>
References: <53947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53947#issuecomment-454306613
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace Thank you. Yes, those nix-build commands work.

``nix-shell -I nixpkgs=. -p python.pkgs.pyvcd`` is what I was using for testing, but this does not use sandboxing.
