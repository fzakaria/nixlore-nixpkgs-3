From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: K3b doesn't find libcdparanoia nor flac encoder
Date: Mon, 02 Apr 2018 11:31:50 +0000
Message-ID: <38325.c377911557@nixpkgs.nixlore.dev>
In-Reply-To: <38325@nixpkgs.nixlore.dev>
References: <38325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38325#issuecomment-377911557
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried adding `flac` and `cdparanoia` on the PATH by adding them on this line:
https://github.com/NixOS/nixpkgs/blob/0fadb81af44fe7f43581a276d2ca863bdb64dd67/pkgs/applications/kde/k3b.nix#L37

Still, the same error.
