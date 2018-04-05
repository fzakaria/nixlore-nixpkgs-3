From: "rail" <rail@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heroku: 3.43.16 -> 6.6.14
Date: Thu, 05 Apr 2018 02:38:27 +0000
Message-ID: <25983.c378803766@nixpkgs.nixlore.dev>
In-Reply-To: <25983@nixpkgs.nixlore.dev>
References: <25983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25983#issuecomment-378803766
X-GitHub-Login: rail
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like [mkYarnPackage](https://github.com/NixOS/nixpkgs/blob/c011843b0cfd3b1f8dd73bbfc06bc8ae3bc17715/pkgs/top-level/all-packages.nix#L5709) may be the easiest way to go.
