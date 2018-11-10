From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerd fails to find containerd
Date: Sat, 10 Nov 2018 18:05:39 +0000
Message-ID: <50170.c437603884@nixpkgs.nixlore.dev>
In-Reply-To: <50170@nixpkgs.nixlore.dev>
References: <50170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50170#issuecomment-437603884
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is why Docker tests currently fail. It seems to be related to https://github.com/docker/docker-ce/commit/f30fc76c1b8b527c07abc1f355902404fdad2842

pinging @NeQuissimus since he has done the upgrade of Docker in nixos/nixpkgs@ff2b0316b4d0c861790fb407aa827a8eaf2634c5 and nixos/nixpkgs@deedc8803ee, in case he is already working on a fix
