From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snakemake: init at 5.2.2
Date: Wed, 29 Aug 2018 10:01:04 +0000
Message-ID: <45730.r150488371@nixpkgs.nixlore.dev>
In-Reply-To: <45730@nixpkgs.nixlore.dev>
References: <45730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45730#pullrequestreview-150488371
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please move the packages to `pkgs/development/python-modules/<name>/default.nix`, as per the comment on top of `pkgs/top-level/python-packages.nix`. It would be also nice if you could have one commit per package, and use `python.pkgs.<name>` in the commit message, instead of just `<name>`.
