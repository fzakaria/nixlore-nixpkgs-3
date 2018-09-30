From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Replace several activation script snippets with declarative configuration
Date: Sun, 30 Sep 2018 19:37:37 +0000
Message-ID: <47563.c425745730@nixpkgs.nixlore.dev>
In-Reply-To: <47563@nixpkgs.nixlore.dev>
References: <47563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47563#issuecomment-425745730
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests can be run by calling `nix-build` on the file in questions. Some file contain test sets in which case you can run `nix-build ./file.nix -A subtest`.
