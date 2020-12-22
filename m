From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix: ulauncher paths finding
Date: Tue, 22 Dec 2020 21:15:33 +0000
Message-ID: <85350.c749779535@nixpkgs.nixlore.dev>
In-Reply-To: <85350@nixpkgs.nixlore.dev>
References: <85350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85350#issuecomment-749779535
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this error when running via `nix run nixpkgs#ulauncher` but not when I do `nix profile install nixpkgs#ulauncher`. I think this relates to `/run/current-system/sw`/.

If this is intended behavior, perhaps `0001-Adjust-get_data_path-for-NixOS.patch` should be appended to provide a helpful error message when no paths are found?
