From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust rls 1.41 does not build on Darwin
Date: Mon, 24 Feb 2020 16:00:21 +0000
Message-ID: <80915.c590402046@nixpkgs.nixlore.dev>
In-Reply-To: <80915@nixpkgs.nixlore.dev>
References: <80915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80915#issuecomment-590402046
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strangely, if I build this using `nix-build -A pkgs.rls`, it works, so I'm closing until I have a more accurate representation.
