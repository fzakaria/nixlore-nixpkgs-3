From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman doesn't work well
Date: Sun, 01 Mar 2020 14:34:50 +0000
Message-ID: <65202.c593103989@nixpkgs.nixlore.dev>
In-Reply-To: <65202@nixpkgs.nixlore.dev>
References: <65202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65202#issuecomment-593103989
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason configuration files in `~/.config` often break and `podman` expects them in `/etc/containers`. So, I have started running podman in an FHS:

https://github.com/danieldk/nix-home/blob/master/overlays/20-podman.nix

So far, so good...
