From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts: update 2017-10-24 -> 2018-11-30
Date: Tue, 04 Dec 2018 19:46:05 +0000
Message-ID: <51500.c444232572@nixpkgs.nixlore.dev>
In-Reply-To: <51500@nixpkgs.nixlore.dev>
References: <51500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51500#issuecomment-444232572
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm confused about the naming of `$out`

On aarch64 it ends up being `/nix/store/<blah>-noto-fonts-${version}`
But on x64-linux it is `/nix/store/<blah>-noto-fonts-${rev}`

It wont prevent the use of the font but I wonder why Nix has a different behaviour
