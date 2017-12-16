From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] solvespace2x: init at 2.x
Date: Sat, 16 Dec 2017 10:28:15 +0000
Message-ID: <32651.c352174791@nixpkgs.nixlore.dev>
In-Reply-To: <32651@nixpkgs.nixlore.dev>
References: <32651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32651#issuecomment-352174791
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can't accept this package without a sha256. This would make the build non-reproducible and would break the package on any system with sandboxed builds. Instead of adding another package with a specific revision, I would rather try to fix the underlying issue of `pkgs.solvespace`.
