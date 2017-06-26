From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin, python: nix-provided pip has trouble building some compiled packages in a virtualenv from within nix-shell
Date: Mon, 26 Jun 2017 18:57:10 +0000
Message-ID: <26876.c311150438@nixpkgs.nixlore.dev>
In-Reply-To: <26876@nixpkgs.nixlore.dev>
References: <26876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26876#issuecomment-311150438
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> using virtualenv through a nix-shell can work but isn't a supported workflow

It _does_ seem to work surprisingly well though (on linux). I realize that it's not an ideal circumstance, but it *does* enable quite an attractive migration path for a project that doesn't want to abandon its `requirements.txt` immediately.

I might try this against master then to get an idea of whether we might be able to take this path in ~6 months time (17.09?).
