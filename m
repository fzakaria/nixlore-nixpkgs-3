From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.topkg: 1.0.0 -> 1.0.1
Date: Thu, 03 Oct 2019 10:58:38 +0000
Message-ID: <69725.c537895992@nixpkgs.nixlore.dev>
In-Reply-To: <69725@nixpkgs.nixlore.dev>
References: <69725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69725#issuecomment-537895992
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-update is the source code of the bot. If we blacklist ocamlPackages, the bot will not make PRs for ocamlPackages.
I think the bot checks if the package builds before making a PR, but it does not build dependent packages.
