From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell or nix-build in systemd service puts processes in wrong cgroup
Date: Wed, 02 Sep 2020 14:02:22 +0000
Message-ID: <58913.c685758051@nixpkgs.nixlore.dev>
In-Reply-To: <58913@nixpkgs.nixlore.dev>
References: <58913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58913#issuecomment-685758051
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the comments! Unfortunately, that didn't seem to fix the issue for me. Perhaps it's because I'm spawning the JupyterLab servers in nix-shell or because I'm not using Systemd Spawner but some default spawner. :confused:
