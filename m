From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update django guardian
Date: Sun, 22 Jan 2017 15:47:03 +0000
Message-ID: <22025.c274338628@nixpkgs.nixlore.dev>
In-Reply-To: <22025@nixpkgs.nixlore.dev>
References: <22025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22025#issuecomment-274338628
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lsix Btw. We are in the progress of moving python packages out of `pkgs/top-level/python-packages.nix` into dedicated files in `./pkgs/development/python-modules` because it is getting to big. 
Unfortunate this is a manual process, so we move new and upgrades python packages there.
