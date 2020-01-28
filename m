From: "arnoldfarkas" <arnoldfarkas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.argparse: init at 1.4.0
Date: Tue, 28 Jan 2020 13:49:53 +0000
Message-ID: <78672.c579254364@nixpkgs.nixlore.dev>
In-Reply-To: <78672@nixpkgs.nixlore.dev>
References: <78672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78672#issuecomment-579254364
X-GitHub-Login: arnoldfarkas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for pointing this out. I actually planned to add powerline-shell after this merged (
https://github.com/NixOS/nixpkgs/compare/master...WorldQuant:wq_powerline-shell?expand=1 which depends on argparse:
https://github.com/b-ryan/powerline-shell/blob/v0.5.4/powerline_shell/__init__.py)

I will follow up on patching in the Nix expression for powerline-shell since the powerline-shell project seems to be abandoned.
