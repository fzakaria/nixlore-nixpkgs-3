From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvncserver: reduce dependencies; only use systemd on linux
Date: Mon, 15 Jan 2018 08:36:04 +0000
Message-ID: <33652.c357614856@nixpkgs.nixlore.dev>
In-Reply-To: <33652@nixpkgs.nixlore.dev>
References: <33652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33652#issuecomment-357614856
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x11vnc seems to be from the same project, but the [x11vnc package][] in nixpkgs doesn't presently use libvncserver from nixpkgs as a dependency.

[x11vnc package]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/X11/x11vnc/default.nix
