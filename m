From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgadmin: make desktop item
Date: Mon, 10 Jul 2017 16:29:57 +0000
Message-ID: <27285.c314160324@nixpkgs.nixlore.dev>
In-Reply-To: <27285@nixpkgs.nixlore.dev>
References: <27285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27285#issuecomment-314160324
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't test it on MacOS since it doesn't use the .desktop file, nor on another Linux distro since they'd expect the .desktop file to be located elsewhere rather than in the Nix store; hence it would be a no-op.

I did a *smoke test* on NixOS unstable, which consisted of checking for a *pgAdmin* menu entry and then launching the application.
