From: "edmundnoble" <edmundnoble@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: System mostly broken after nix-channel --update
Date: Sun, 01 Jul 2018 02:20:31 +0000
Message-ID: <42831.c401578447@nixpkgs.nixlore.dev>
In-Reply-To: <42831@nixpkgs.nixlore.dev>
References: <42831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42831#issuecomment-401578447
X-GitHub-Login: edmundnoble
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clarify: `nixos-rebuild` doesn't download anything when it does this. I don't see why that would relate to mass-rebuild PRs, assuming you mean PRs that update a lot of things at once.
