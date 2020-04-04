From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update nixUnstable + nixFlakes, remove nix1
Date: Sat, 04 Apr 2020 18:29:30 +0000
Message-ID: <84214.c609070357@nixpkgs.nixlore.dev>
In-Reply-To: <84214@nixpkgs.nixlore.dev>
References: <84214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84214#issuecomment-609070357
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hope I'm not being too annoying: most recent eval failure is because you didn't also remove the `nix1` attribute from `top-level/all-packages.nix`. I'd link to the line, but GitHub doesn't load 25k lines; it's line 25446, or thereabouts.
