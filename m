From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sublime3: open new link does not work
Date: Sat, 09 Nov 2019 12:10:22 +0000
Message-ID: <73077.c552093938@nixpkgs.nixlore.dev>
In-Reply-To: <73077@nixpkgs.nixlore.dev>
References: <73077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73077#issuecomment-552093938
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this libredirect version specific to NixOS or is it configured?

The sources are in `pkgs/build-support/libredirect`. It's Nix-specific as we don't have store executables in `/usr/bin` (I'm **not** sure though how good it works on other distros with Nix installed)
