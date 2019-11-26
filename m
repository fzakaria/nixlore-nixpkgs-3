From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman doesn't work well
Date: Tue, 26 Nov 2019 19:10:31 +0000
Message-ID: <65202.c558775869@nixpkgs.nixlore.dev>
In-Reply-To: <65202@nixpkgs.nixlore.dev>
References: <65202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65202#issuecomment-558775869
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a `shell.nix` that's completely self-contained for running podman: https://gist.github.com/adisbladis/187204cb772800489ee3dac4acdd9947.
It also maps the `docker` command to `podman` within the shell.

The only thing you have to setup globally is the subuid/subgid ranges for your user.
