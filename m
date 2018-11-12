From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk/icons: (re)build icon theme caches
Date: Mon, 12 Nov 2018 19:33:23 +0000
Message-ID: <48116.c438002292@nixpkgs.nixlore.dev>
In-Reply-To: <48116@nixpkgs.nixlore.dev>
References: <48116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48116#issuecomment-438002292
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah maybe leave it in system-path.nix for now? I’m not sure how else to handle it though… We want it to work in every gtk based de.
