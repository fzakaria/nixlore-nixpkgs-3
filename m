From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] criterion: init at 2.3.3
Date: Wed, 09 Oct 2019 00:12:57 +0000
Message-ID: <70403.c539756466@nixpkgs.nixlore.dev>
In-Reply-To: <70403@nixpkgs.nixlore.dev>
References: <70403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70403#issuecomment-539756466
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess you forgot to add your package to `pkgs/top-level/all-packages.nix`? On reviewing your PR
(`nix-review pr 70403`) the result is that no packages have been build. Please look into this :)
