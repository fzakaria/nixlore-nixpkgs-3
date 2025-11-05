From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild: Ask for admin privileges
Date: Wed, 05 Nov 2025 15:11:49 +0000
Message-ID: <55802.c3491789656@nixpkgs.nixlore.dev>
In-Reply-To: <55802@nixpkgs.nixlore.dev>
References: <55802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55802#issuecomment-3491789656
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In `nixos-rebuild-ng`, `--sudo` should work in the non-remote case correctly and we have `--ask-sudo-password` that asks the `sudo` password once for the user session instead of every time (it also will only use sudo when needed, e.g., during activation but not during build).

So I will close this issue.
