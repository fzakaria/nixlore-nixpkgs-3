From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider changing `nixpkgs-overlays` to a list of paths
Date: Tue, 04 Jul 2017 08:33:48 +0000
Message-ID: <27065.c312816263@nixpkgs.nixlore.dev>
In-Reply-To: <27065@nixpkgs.nixlore.dev>
References: <27065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27065#issuecomment-312816263
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@knedlsepp as the current overlay check is listing the subdirectories inside the directory anyway. Do I understand correctly that what would be enough for your use case is just to be able to put a `.nix` file into the overlay directory that imports from a fetched tarball?
