From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: movit build fails
Date: Wed, 07 Nov 2018 22:32:17 +0000
Message-ID: <49883.c436802273@nixpkgs.nixlore.dev>
In-Reply-To: <49883@nixpkgs.nixlore.dev>
References: <49883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49883#issuecomment-436802273
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference: Here is an overlay that builds updated kdenlive, movit and mlt 

* https://github.com/coreyoconnor/nix_configs/blob/master/overlays/standard.nix#L56

Ignore the kdenlive version. The only odd part is `GTEST_DIR = "${self.gtest.src}/googletest";` in movit.
