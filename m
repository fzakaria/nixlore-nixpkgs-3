From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minor documentation nitpick: Python development mode
Date: Tue, 18 Sep 2018 17:18:30 +0000
Message-ID: <46775.c422476287@nixpkgs.nixlore.dev>
In-Reply-To: <46775@nixpkgs.nixlore.dev>
References: <46775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46775#issuecomment-422476287
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct, any `.nix` file works, it's just that by convention we call it `shell.nix` and `nix-shell` also chooses `shell.nix` over `default.nix`.
