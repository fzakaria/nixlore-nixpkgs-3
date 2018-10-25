From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recursive nix?
Date: Thu, 25 Oct 2018 07:33:22 +0000
Message-ID: <34284.c432945459@nixpkgs.nixlore.dev>
In-Reply-To: <34284@nixpkgs.nixlore.dev>
References: <34284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34284#issuecomment-432945459
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean exporting (in the Unix process environment variable sense) `NIX_STATE_DIR` and similar variables as listed in the manpages to point to an alternative writeable location for store and metadata. This does mean full rebuild, but if you only need to evaluate Nix expressions without running the build, it shouldn't be a problem.
