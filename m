From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: remove extraneous output from JSON
Date: Mon, 04 Jul 2016 12:26:24 +0000
Message-ID: <16701.c230279015@nixpkgs.nixlore.dev>
In-Reply-To: <16701@nixpkgs.nixlore.dev>
References: <16701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16701#issuecomment-230279015
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically, this fixes a regression caused by commit f56ab9e5e4 ("nix-prefetch-git: Include the date in the machine-readable [...]").
