From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchgit: output improvements
Date: Fri, 26 Feb 2016 23:06:26 +0000
Message-ID: <11671.c189520409@nixpkgs.nixlore.dev>
In-Reply-To: <11671@nixpkgs.nixlore.dev>
References: <11671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11671#issuecomment-189520409
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes ! Do you care to rebase the change ?
Some tooling might depend on the default output but if you add a `--format=nix` option it should be fine.
