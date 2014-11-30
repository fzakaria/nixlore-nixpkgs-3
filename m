From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] CRAN R packages, rewritten
Date: Sun, 30 Nov 2014 22:30:22 +0000
Message-ID: <5078.c65003426@nixpkgs.nixlore.dev>
In-Reply-To: <5078@nixpkgs.nixlore.dev>
References: <5078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5078#issuecomment-65003426
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't like the name `sources.nix` much. It's too generic and doesn't convey any meaning. The name `cran-packages.nix` was superior, IMHO. Can't we get along with _two_ files instead of three, i.e. `default.nix` and `cran-packages.nix`?
