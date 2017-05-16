From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3lock-pixeled: init at 1.1.0
Date: Tue, 16 May 2017 04:53:22 +0000
Message-ID: <25761.c301675047@nixpkgs.nixlore.dev>
In-Reply-To: <25761@nixpkgs.nixlore.dev>
References: <25761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25761#issuecomment-301675047
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a patchPhase (inspired by `i3lock-fancy` derivation) which replaces all executables with fully-qualified nix-store paths.

Furthermroe I squashed everything into a single commit to avoid a bloated history.
