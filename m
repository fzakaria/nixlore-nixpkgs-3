From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Run check phase by default
Date: Sat, 15 Dec 2018 12:55:52 +0000
Message-ID: <33599.c447566527@nixpkgs.nixlore.dev>
In-Reply-To: <33599@nixpkgs.nixlore.dev>
References: <33599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33599#issuecomment-447566527
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `nix-build` you need to add `doCheckByDefault` into `~/.config/nixpkgs/config.nix` (or similar, see `pkgs/top-level/impure.nix`).
