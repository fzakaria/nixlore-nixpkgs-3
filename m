From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell or nix-build in systemd service puts processes in wrong cgroup
Date: Thu, 06 Aug 2020 14:14:06 +0000
Message-ID: <58913.c669953728@nixpkgs.nixlore.dev>
In-Reply-To: <58913@nixpkgs.nixlore.dev>
References: <58913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58913#issuecomment-669953728
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jluttine I am running into this exact same issue when writting the jupyterhub service for nixos https://github.com/NixOS/nixpkgs/pull/94783. Going to see if I can figure this out.
