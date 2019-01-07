From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.entrypoints: 0.2.3 -> 0.3
Date: Mon, 07 Jan 2019 22:08:01 +0000
Message-ID: <53593.c452099295@nixpkgs.nixlore.dev>
In-Reply-To: <53593@nixpkgs.nixlore.dev>
References: <53593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53593#issuecomment-452099295
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-review` shows that this breaks `nbconvert` and therefore jupyter. So it should not be merged in isolation. @FRidh can I re-target the PR somewhere or is your python branch still regarded private?
