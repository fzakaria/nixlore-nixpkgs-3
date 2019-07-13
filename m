From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker.nix: Add options for named volumes and networks
Date: Sat, 13 Jul 2019 09:38:41 +0000
Message-ID: <64580.c511107851@nixpkgs.nixlore.dev>
In-Reply-To: <64580@nixpkgs.nixlore.dev>
References: <64580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64580#issuecomment-511107851
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unsure about these abstractions being in `docker.nix` file. Can we split into two files, one only managing docker service, and other managing these additional abstractions over networking and volumes. It's just for sake of having clear boundaries defined, so refactoring and testing is easier.
