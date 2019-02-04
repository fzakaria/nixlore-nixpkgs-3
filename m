From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce the primesieve package
Date: Mon, 04 Feb 2019 13:31:08 +0000
Message-ID: <55196.c460250481@nixpkgs.nixlore.dev>
In-Reply-To: <55196@nixpkgs.nixlore.dev>
References: <55196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55196#issuecomment-460250481
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I add nothing and wait for the next `hackage-packages.nix` to fix itself?

Yes, I think that is the way to go. The problem with manually editing `hackage-packages.nix` is that you don't know whether our automatic process will actually produce a working version of the build once it's been run. The only way to know that for sure is to create the patch by running `hackage2nix` locally to generate the modifications.
